#!/usr/bin/env python3
"""
Independent static PE64 mapper for StarCraft II (Versions/Base96242/SC2_x64.exe).
Extracts:
  1. PE sections & .pdata RUNTIME_FUNCTION table (exact x64 function boundaries)
  2. MSVC x64 RTTI CompleteObjectLocator + TypeDescriptor + VTable mapping (if RTTI present)
  3. Domain-filtered .rdata strings + .text RIP-relative xrefs mapped to enclosing functions
  4. Pathfinding / Terrain / Footprint / Movement / Sync / Behavior anchor summary
"""

import bisect
import json
import os
import re
import struct
import sys
from collections import defaultdict

TARGET = "/Volumes/新加卷/StarCraft II/Versions/Base96242/SC2_x64.exe"
OUT_DIR = "/Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/01_pathfinding/static_index"


class PE64:
    def __init__(self, path: str):
        self.path = path
        with open(path, "rb") as f:
            self.data = f.read()
        self.pe_off = struct.unpack_from("<I", self.data, 0x3C)[0]
        sig, machine, nsec = struct.unpack_from("<4sHH", self.data, self.pe_off)
        assert sig == b"PE\x00\x00" and machine == 0x8664, f"Not PE64: {sig} {hex(machine)}"
        opt_size = struct.unpack_from("<H", self.data, self.pe_off + 20)[0]
        self.image_base = struct.unpack_from("<Q", self.data, self.pe_off + 24 + 24)[0]
        self.sections = []
        sec_off = self.pe_off + 24 + opt_size
        for i in range(nsec):
            s = sec_off + i * 40
            name = self.data[s : s + 8].rstrip(b"\x00").decode("latin1")
            vsize, vaddr, rsize, roff, _, _, _, _, chars = struct.unpack_from("<IIIIIIHHI", self.data, s + 8)
            self.sections.append(
                {
                    "name": name,
                    "vaddr": vaddr,
                    "vsize": vsize,
                    "rsize": rsize,
                    "roff": roff,
                    "chars": chars,
                }
            )
        self.sec_by_name = {s["name"]: s for s in self.sections}

    def rva_to_off(self, rva: int):
        for s in self.sections:
            if s["vaddr"] <= rva < s["vaddr"] + s["rsize"]:
                return s["roff"] + (rva - s["vaddr"])
        return None

    def off_to_rva(self, off: int):
        for s in self.sections:
            if s["roff"] <= off < s["roff"] + s["rsize"]:
                return s["vaddr"] + (off - s["roff"])
        return None

    def read_cstr_rva(self, rva: int, maxlen: int = 256):
        off = self.rva_to_off(rva)
        if off is None:
            return None
        end = self.data.find(b"\x00", off, min(len(self.data), off + maxlen))
        if end == -1:
            return None
        raw = self.data[off:end]
        if not raw or any(b < 0x20 or b > 0x7E for b in raw):
            return None
        return raw.decode("ascii")


def parse_pdata(pe: PE64):
    sec = pe.sec_by_name[".pdata"]
    start = sec["roff"]
    count = min(sec["vsize"], sec["rsize"]) // 12
    funcs = []
    begins = []
    for i in range(count):
        b, e, u = struct.unpack_from("<III", pe.data, start + i * 12)
        if b == 0 and e == 0:
            continue
        funcs.append((b, e, u))
        begins.append(b)
    return funcs, begins


def lookup_func(rva: int, funcs, begins):
    idx = bisect.bisect_right(begins, rva) - 1
    if idx >= 0:
        b, e, u = funcs[idx]
        if b <= rva < e:
            return (b, e)
    return None


def scan_rtti(pe: PE64):
    """Scan .rdata for MSVC x64 RTTICompleteObjectLocator (signature=1, pSelf==self_rva)."""
    rdata = pe.sec_by_name[".rdata"]
    data = pe.data
    r_start = rdata["roff"]
    r_end = r_start + rdata["rsize"]
    v_start = rdata["vaddr"]
    v_end = v_start + rdata["vsize"]
    text = pe.sec_by_name[".text"]
    t_start = pe.image_base + text["vaddr"]
    t_end = t_start + text["vsize"]

    # Step 1: find all CompleteObjectLocator RVAs
    cols = {}  # col_rva -> (type_name, offset, cd_offset, chd_rva)
    for off in range(r_start, r_end - 24, 4):
        sig = struct.unpack_from("<I", data, off)[0]
        if sig != 1:
            continue
        self_rva = v_start + (off - r_start)
        p_self = struct.unpack_from("<I", data, off + 20)[0]
        if p_self != self_rva:
            continue
        offset, cd_offset, p_td, p_chd = struct.unpack_from("<IIII", data, off + 4)
        if not (v_start <= p_chd < v_end):
            continue
        # TypeDescriptor lives in .data (usually) or .rdata; name is at p_td + 16
        name = pe.read_cstr_rva(p_td + 16, 256)
        if name and name.startswith(".?A"):
            cols[self_rva] = {
                "name": name,
                "offset": offset,
                "cd_offset": cd_offset,
                "chd_rva": p_chd,
                "col_va": pe.image_base + self_rva,
            }

    # Step 2: find vtables in .rdata whose [-8] meta-pointer equals col_va
    col_va_set = {info["col_va"]: rva for rva, info in cols.items()}
    vtables = []
    for off in range(r_start, r_end - 16, 8):
        val = struct.unpack_from("<Q", data, off)[0]
        col_rva = col_va_set.get(val)
        if col_rva is None:
            continue
        # Next qword should be first virtual method pointer in .text
        vtable_off = off + 8
        vtable_va = pe.image_base + v_start + (vtable_off - r_start)
        methods = []
        moff = vtable_off
        while moff + 8 <= r_end and len(methods) < 256:
            mptr = struct.unpack_from("<Q", data, moff)[0]
            if t_start <= mptr < t_end:
                methods.append(mptr)
                moff += 8
            else:
                break
        if methods:
            info = cols[col_rva]
            vtables.append(
                {
                    "name": info["name"],
                    "offset": info["offset"],
                    "vtable_va": hex(vtable_va),
                    "col_va": hex(info["col_va"]),
                    "method_count": len(methods),
                    "methods": [hex(m) for m in methods[:20]],
                }
            )
    return cols, vtables


def scan_strings_and_xrefs(pe: PE64, funcs, begins):
    """Extract ASCII strings in .rdata, filter by domain keywords, and find .text RIP-relative xrefs."""
    rdata = pe.sec_by_name[".rdata"]
    text = pe.sec_by_name[".text"]
    r_bytes = pe.data[rdata["roff"] : rdata["roff"] + rdata["rsize"]]
    r_vaddr = rdata["vaddr"]

    # Extract printable ASCII strings >= 5 chars
    str_re = re.compile(rb"[\x20-\x7e]{5,240}\x00")
    domains = {
        "pathfinding_terrain": re.compile(
            r"(pathing|pathfind|pathgrid|navmesh|cdt|triang|portal|funnel|region|clearance|"
            r"footprint|cliff|creep|terrain|heightmap|heightfield|walkable|buildable|"
            r"placement|blocker|obstacle|unpathable|collision|separation|pushpriority|"
            r"avoidance|steering|herd|formation|mover|astar|a\*|waypt|waypoint|dijkstra|"
            r"flowfield|spatial|quadtree|kdtree|gridcell|subcell|mapbounds|t3terrain|pathinfo)",
            re.IGNORECASE,
        ),
        "networking_sync": re.compile(
            r"(lockstep|desync|checksum|synchash|syncframe|gameloop|turnlength|commandqueue|"
            r"replay|fixedpoint|cfixed|determinis|netturn|netcmd|netgame|turncmd)",
            re.IGNORECASE,
        ),
        "unit_behavior": re.compile(
            r"(cabil|cbehavior|ceffect|corder|cunit|cweapon|cturret|cmover|backswing|"
            r"damagepoint|acquire|leash|threat|orderqueue|attackmove|holdposition)",
            re.IGNORECASE,
        ),
    }

    matched_strings = {}  # rva -> (text, [domains])
    domain_counts = defaultdict(int)
    for m in str_re.finditer(r_bytes):
        s = m.group(0)[:-1].decode("ascii")
        hit_domains = [d for d, rx in domains.items() if rx.search(s)]
        if hit_domains:
            rva = r_vaddr + m.start()
            matched_strings[rva] = (s, hit_domains)
            for d in hit_domains:
                domain_counts[d] += 1

    # Scan .text for RIP-relative LEA (48/4c 8d [mod=00, rm=101] disp32) pointing to matched_strings
    t_bytes = pe.data[text["roff"] : text["roff"] + text["rsize"]]
    t_vaddr = text["vaddr"]
    t_len = len(t_bytes)
    xrefs = defaultdict(list)  # str_rva -> [(insn_va, func_va, func_size)]

    # Fast scan using regex for LEA reg, [RIP+disp32]
    # Matches REX (48 or 4C) + 8D + ModRM where (modrm & 0xC7) == 0x05 + 4-byte disp32
    lea_re = re.compile(rb"[\x48\x4c]\x8d[\x05\x0d\x15\x1d\x25\x2d\x35\x3d]")
    for m in lea_re.finditer(t_bytes):
        pos = m.start()
        if pos + 7 > t_len:
            continue
        disp = struct.unpack_from("<i", t_bytes, pos + 3)[0]
        target_rva = t_vaddr + pos + 7 + disp
        if target_rva in matched_strings:
            insn_rva = t_vaddr + pos
            fn = lookup_func(insn_rva, funcs, begins)
            fn_va = hex(pe.image_base + fn[0]) if fn else None
            fn_size = (fn[1] - fn[0]) if fn else 0
            xrefs[target_rva].append(
                {
                    "insn_va": hex(pe.image_base + insn_rva),
                    "func_va": fn_va,
                    "func_size": fn_size,
                }
            )

    return matched_strings, domain_counts, xrefs


def main():
    os.makedirs(OUT_DIR, exist_ok=True)
    print(f"[1/4] Loading PE64: {TARGET}")
    pe = PE64(TARGET)
    print(f"      ImageBase={hex(pe.image_base)}, sections={len(pe.sections)}")

    print("[2/4] Parsing .pdata RUNTIME_FUNCTION table...")
    funcs, begins = parse_pdata(pe)
    print(f"      Functions indexed: {len(funcs)}")

    print("[3/4] Scanning MSVC x64 RTTI & VTables...")
    cols, vtables = scan_rtti(pe)
    print(f"      CompleteObjectLocators: {len(cols)}, VTables recovered: {len(vtables)}")

    # Save all RTTI vtables
    with open(os.path.join(OUT_DIR, "rtti_vtables.json"), "w") as f:
        json.dump(vtables, f, indent=2)

    # Filter interesting RTTI classes
    interesting_rx = re.compile(
        r"(Path|Nav|Mesh|Terrain|Grid|Region|Footprint|Placement|Blocker|Obstacle|"
        r"Collision|Mover|Herd|Steer|Avoid|Unit|Order|Abil|Behavior|Effect|Weapon|"
        r"Turret|Sync|Net|Turn|Replay|Fixed|Game|World|Map|Cliff|Creep|Clearance|Spatial)",
        re.IGNORECASE,
    )
    interesting_vt = [v for v in vtables if interesting_rx.search(v["name"])]
    with open(os.path.join(OUT_DIR, "rtti_interesting.json"), "w") as f:
        json.dump(interesting_vt, f, indent=2)
    print(f"      Domain-relevant VTables: {len(interesting_vt)}")

    print("[4/4] Scanning .rdata strings & .text RIP-relative LEA xrefs...")
    matched_strings, domain_counts, xrefs = scan_strings_and_xrefs(pe, funcs, begins)
    print(f"      Matched strings: {len(matched_strings)}, by domain: {dict(domain_counts)}")
    print(f"      Strings with >=1 .text LEA xref: {len(xrefs)}")

    # Organize per-domain string+xref records
    for dom in ("pathfinding_terrain", "networking_sync", "unit_behavior"):
        rows = []
        func_hits = defaultdict(list)
        for rva, (s, doms) in matched_strings.items():
            if dom not in doms:
                continue
            xs = xrefs.get(rva, [])
            rows.append(
                {
                    "str_va": hex(pe.image_base + rva),
                    "string": s,
                    "xref_count": len(xs),
                    "xrefs": xs[:10],
                }
            )
            for x in xs:
                if x["func_va"]:
                    func_hits[x["func_va"]].append((s, x["func_size"]))
        rows.sort(key=lambda r: (-r["xref_count"], r["str_va"]))
        with open(os.path.join(OUT_DIR, f"strings_{dom}.json"), "w") as f:
            json.dump(rows, f, indent=2)

        # Rank functions by distinct string hits
        ranked_funcs = []
        for fva, hits in func_hits.items():
            uniq_strs = sorted(set(h[0] for h in hits))
            fsize = hits[0][1]
            ranked_funcs.append(
                {
                    "func_va": fva,
                    "func_size": fsize,
                    "unique_string_hits": len(uniq_strs),
                    "strings": uniq_strs[:25],
                }
            )
        ranked_funcs.sort(key=lambda r: (-r["unique_string_hits"], -r["func_size"]))
        with open(os.path.join(OUT_DIR, f"top_funcs_{dom}.json"), "w") as f:
            json.dump(ranked_funcs[:300], f, indent=2)
        print(f"      [{dom}] strings={len(rows)}, functions_with_xrefs={len(ranked_funcs)}")

    summary = {
        "target": TARGET,
        "image_base": hex(pe.image_base),
        "pdata_function_count": len(funcs),
        "rtti_col_count": len(cols),
        "rtti_vtable_count": len(vtables),
        "rtti_interesting_count": len(interesting_vt),
        "string_domain_counts": dict(domain_counts),
        "strings_with_lea_xref": len(xrefs),
    }
    with open(os.path.join(OUT_DIR, "summary.json"), "w") as f:
        json.dump(summary, f, indent=2)
    print("DONE ->", OUT_DIR)


if __name__ == "__main__":
    main()
