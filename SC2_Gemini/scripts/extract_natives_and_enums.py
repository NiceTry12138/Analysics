#!/usr/bin/env python3
"""
Independent extractor for SC2 Base96242/SC2_x64.exe:
  1. Galaxy Native Function Registry inside 0x1400e5f50 (maps script API name -> C++ handler VA)
  2. Engine Reflection Enum & Field Strings inside key Footprint/Pathing/Terrain/Unit registration functions
  3. Map/Terrain file layer names registered in 0x140019f00..0x14001b000
"""

import bisect
import json
import os
import re
import struct

TARGET = "/Volumes/新加卷/StarCraft II/Versions/Base96242/SC2_x64.exe"
OUT_DIR = "/Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/01_pathfinding/static_index"


class PE64:
    def __init__(self, path: str):
        with open(path, "rb") as f:
            self.data = f.read()
        pe_off = struct.unpack_from("<I", self.data, 0x3C)[0]
        opt_size = struct.unpack_from("<H", self.data, pe_off + 20)[0]
        self.image_base = struct.unpack_from("<Q", self.data, pe_off + 24 + 24)[0]
        nsec = struct.unpack_from("<H", self.data, pe_off + 6)[0]
        self.sections = {}
        sec_off = pe_off + 24 + opt_size
        for i in range(nsec):
            s = sec_off + i * 40
            name = self.data[s : s + 8].rstrip(b"\x00").decode("latin1")
            vsize, vaddr, rsize, roff, _, _, _, _, chars = struct.unpack_from("<IIIIIIHHI", self.data, s + 8)
            self.sections[name] = (vaddr, vsize, roff, rsize)
        # pdata
        pv, pvs, pro, prs = self.sections[".pdata"]
        self.funcs = []
        self.begins = []
        for i in range(min(pvs, prs) // 12):
            b, e, u = struct.unpack_from("<III", self.data, pro + i * 12)
            if b or e:
                self.funcs.append((b, e))
                self.begins.append(b)

    def rva_to_off(self, rva: int):
        for vaddr, vsize, roff, rsize in self.sections.values():
            if vaddr <= rva < vaddr + rsize:
                return roff + (rva - vaddr)
        return None

    def read_cstr_rva(self, rva: int, maxlen: int = 200):
        off = self.rva_to_off(rva)
        if off is None:
            return None
        end = self.data.find(b"\x00", off, min(len(self.data), off + maxlen))
        if end == -1 or end == off:
            return None
        raw = self.data[off:end]
        if any(b < 0x20 or b > 0x7E for b in raw):
            return None
        return raw.decode("ascii")

    def get_func_bounds(self, func_va: int):
        rva = func_va - self.image_base
        idx = bisect.bisect_right(self.begins, rva) - 1
        if idx >= 0 and self.funcs[idx][0] <= rva < self.funcs[idx][1]:
            return self.funcs[idx]
        return None

    def scan_leas_in_range(self, start_rva: int, end_rva: int):
        """Return list of (insn_rva, reg_id, target_rva) for RIP-relative LEA in [start_rva, end_rva)."""
        tv, tvs, tro, trs = self.sections[".text"]
        s_off = tro + (start_rva - tv)
        e_off = tro + (end_rva - tv)
        buf = self.data[s_off:e_off]
        out = []
        # Match REX.W (0x48 or 0x4C) + 0x8D + ModRM (mod=00, rm=101 -> reg*8+5) + disp32
        lea_re = re.compile(rb"([\x48\x4c])\x8d([\x05\x0d\x15\x1d\x25\x2d\x35\x3d])")
        for m in lea_re.finditer(buf):
            pos = m.start()
            if pos + 7 > len(buf):
                continue
            rex = m.group(1)[0]
            modrm = m.group(2)[0]
            reg = ((modrm >> 3) & 7) + (8 if rex == 0x4C else 0)
            disp = struct.unpack_from("<i", buf, pos + 3)[0]
            insn_rva = start_rva + pos
            target_rva = insn_rva + 7 + disp
            out.append((insn_rva, reg, target_rva))
        return out


def main():
    pe = PE64(TARGET)
    tv, tvs, _, _ = pe.sections[".text"]
    rv, rvs, _, _ = pe.sections[".rdata"]

    # 1. Extract Galaxy Native Registry from 0x1400e5f50
    fb = pe.get_func_bounds(0x1400E5F50)
    print("Galaxy registry func bounds:", hex(pe.image_base + fb[0]), "..", hex(pe.image_base + fb[1]))
    leas = pe.scan_leas_in_range(fb[0], fb[1])
    # Inspect pattern: typically LEA reg1, handler(.text) + LEA reg2, name(.rdata) or vice versa before CALL
    natives = []
    last_text = None
    last_str = None
    for insn_rva, reg, target_rva in leas:
        if tv <= target_rva < tv + tvs:
            last_text = (insn_rva, reg, target_rva)
        elif rv <= target_rva < rv + rvs:
            s = pe.read_cstr_rva(target_rva)
            if s and re.match(r"^[A-Za-z][A-Za-z0-9_]{2,80}$", s):
                last_str = (insn_rva, reg, target_rva, s)
        # If we have a close pair (within 40 bytes) of one .text func and one .rdata name
        if last_text and last_str and abs(last_text[0] - last_str[0]) <= 40:
            # Verify target_rva is a .pdata function start
            hb = pe.get_func_bounds(pe.image_base + last_text[2])
            natives.append(
                {
                    "name": last_str[3],
                    "handler_va": hex(pe.image_base + last_text[2]),
                    "handler_size": (hb[1] - hb[0]) if hb else 0,
                    "reg_site_va": hex(pe.image_base + min(last_text[0], last_str[0])),
                    "name_reg": last_str[1],
                    "fn_reg": last_text[1],
                }
            )
            last_text = None
            last_str = None

    print(f"Extracted Galaxy natives: {len(natives)}")
    with open(os.path.join(OUT_DIR, "galaxy_natives.json"), "w") as f:
        json.dump(natives, f, indent=2)

    # Filter pathing/terrain/placement/unit-move/region/footprint natives
    path_rx = re.compile(
        r"(Path|Terrain|Cliff|Height|Creep|Footprint|Placement|Blocker|Region|Move|Herd|Collision|Radius|Order|Waypoint|Speed|Facing|Turn|Position)",
        re.I,
    )
    path_natives = [n for n in natives if path_rx.search(n["name"])]
    with open(os.path.join(OUT_DIR, "galaxy_path_natives.json"), "w") as f:
        json.dump(path_natives, f, indent=2)
    print(f"Pathing/Terrain/Movement related natives: {len(path_natives)}")
    print("--- Key Pathing/Terrain/Placement/Blocker/Cliff Natives ---")
    key_rx = re.compile(r"(Path|Cliff|Height|Footprint|Placement|Blocker|Terrain|Creep|Herd)", re.I)
    for n in path_natives:
        if key_rx.search(n["name"]):
            print(f"  {n['name']:36s} -> {n['handler_va']} (size={n['handler_size']})")

    # 2. Extract reflection strings in key struct/enum registration functions
    reflect_funcs = {
        "CFootprint_schema": 0x1403CD520,
        "EFootprint_enums": 0x14052D360,
        "EPathingType_enum": 0x14053F6E0,
        "EPathingConfig_PlacementTest_enums": 0x1404FB680,
        "EMover_EPlacement_enums": 0x140533240,
        "CTerrain_Pathing_schema": 0x1404CAB00,
        "CMover_Clearance_schema": 0x140435EC0,
        "CGame_PathingConfig_schema": 0x140213D10,
    }
    reflect_dump = {}
    print("\n=== Reflection Schemas & Enums ===")
    for label, fva in reflect_funcs.items():
        b = pe.get_func_bounds(fva)
        if not b:
            continue
        fleas = pe.scan_leas_in_range(b[0], b[1])
        strs = []
        seen = set()
        for _, _, trva in fleas:
            if rv <= trva < rv + rvs:
                s = pe.read_cstr_rva(trva)
                if s and s not in seen:
                    seen.add(s)
                    strs.append(s)
        reflect_dump[label] = {"func_va": hex(fva), "size": b[1] - b[0], "strings": strs}
        print(f"\n[{label}] {hex(fva)} ({len(strs)} strings):")
        print("  ", ", ".join(strs[:60]))
        if len(strs) > 60:
            print(f"   ... (+{len(strs)-60} more)")

    with open(os.path.join(OUT_DIR, "reflection_schemas.json"), "w") as f:
        json.dump(reflect_dump, f, indent=2)

    # 3. Scan map layer strings in 0x140019c00 .. 0x14001b400
    print("\n=== Map / Terrain Archive Layer Registrations (0x140019c00..0x14001b400) ===")
    mleas = pe.scan_leas_in_range(0x19C00, 0x1B400)
    layer_strs = []
    for insn_rva, reg, trva in mleas:
        if rv <= trva < rv + rvs:
            s = pe.read_cstr_rva(trva)
            if s:
                fn = pe.get_func_bounds(pe.image_base + insn_rva)
                layer_strs.append((hex(pe.image_base + fn[0]) if fn else hex(pe.image_base + insn_rva), s))
    seen_l = set()
    for fva, s in layer_strs:
        if (fva, s) not in seen_l:
            seen_l.add((fva, s))
            print(f"  {fva} : {s}")


if __name__ == "__main__":
    main()
