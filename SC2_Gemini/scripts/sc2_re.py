#!/usr/bin/env python3
"""
Ultra-fast x86-64 static RE toolkit for SC2 Base96242/SC2_x64.exe powered by Capstone 5 + PE64 .pdata.
Subcommands:
  disasm <VA[:max_bytes]> ...       Disassemble functions (exact .pdata bounds) with RIP-relative string/float/global annotations
  callers <VA>                      Find all direct call/jmp (E8/E9) callers in .text, mapped to enclosing .pdata functions
  xref <VA>                         Find all RIP-relative references in .text to target VA (global/string/vtable/func)
  bytes <VA> <len>                  Hex + uint32/uint64/float/ascii dump at VA
"""

import bisect
import ctypes
import re
import struct
import sys

TARGET = "/Volumes/新加卷/StarCraft II/Versions/Base96242/SC2_x64.exe"
LIBCS = "/opt/homebrew/opt/capstone/lib/libcapstone.5.dylib"


# Capstone 5 minimal ctypes bindings (CS_ARCH_X86=3, CS_MODE_64=8)
class cs_insn(ctypes.Structure):
    _fields_ = [
        ("id", ctypes.c_uint),
        ("address", ctypes.c_uint64),
        ("size", ctypes.c_uint16),
        ("bytes", ctypes.c_ubyte * 24),
        ("mnemonic", ctypes.c_char * 32),
        ("op_str", ctypes.c_char * 160),
        ("detail", ctypes.c_void_p),
    ]


class CapstoneX64:
    def __init__(self):
        self.lib = ctypes.CDLL(LIBCS)
        self.lib.cs_open.argtypes = [ctypes.c_int, ctypes.c_int, ctypes.POINTER(ctypes.c_size_t)]
        self.lib.cs_open.restype = ctypes.c_int
        self.lib.cs_disasm.argtypes = [
            ctypes.c_size_t,
            ctypes.c_char_p,
            ctypes.c_size_t,
            ctypes.c_uint64,
            ctypes.c_size_t,
            ctypes.POINTER(ctypes.POINTER(cs_insn)),
        ]
        self.lib.cs_disasm.restype = ctypes.c_size_t
        self.lib.cs_free.argtypes = [ctypes.POINTER(cs_insn), ctypes.c_size_t]
        self.lib.cs_close.argtypes = [ctypes.POINTER(ctypes.c_size_t)]
        self.handle = ctypes.c_size_t()
        # In Capstone 5: CS_ARCH_X86 = 3, CS_MODE_64 = 1 << 3 = 8
        err = self.lib.cs_open(3, 8, ctypes.byref(self.handle))
        if err != 0:
            raise RuntimeError(f"cs_open failed: {err}")

    def disasm(self, code: bytes, addr: int, max_insns: int = 0):
        ptr = ctypes.POINTER(cs_insn)()
        count = self.lib.cs_disasm(self.handle, code, len(code), addr, max_insns, ctypes.byref(ptr))
        out = []
        for i in range(count):
            ins = ptr[i]
            out.append((ins.address, ins.size, ins.mnemonic.decode("ascii"), ins.op_str.decode("ascii")))
        if count:
            self.lib.cs_free(ptr, count)
        return out


class PE64:
    def __init__(self, path=TARGET):
        with open(path, "rb") as f:
            self.data = f.read()
        pe_off = struct.unpack_from("<I", self.data, 0x3C)[0]
        opt_size = struct.unpack_from("<H", self.data, pe_off + 20)[0]
        self.image_base = struct.unpack_from("<Q", self.data, pe_off + 24 + 24)[0]
        nsec = struct.unpack_from("<H", self.data, pe_off + 6)[0]
        self.sections = []
        self.sec_map = {}
        sec_off = pe_off + 24 + opt_size
        for i in range(nsec):
            s = sec_off + i * 40
            name = self.data[s : s + 8].rstrip(b"\x00").decode("latin1")
            vsize, vaddr, rsize, roff, _, _, _, _, chars = struct.unpack_from("<IIIIIIHHI", self.data, s + 8)
            info = {"name": name, "vaddr": vaddr, "vsize": vsize, "rsize": rsize, "roff": roff, "chars": chars}
            self.sections.append(info)
            self.sec_map[name] = info
        # pdata
        ps = self.sec_map[".pdata"]
        self.funcs = []
        self.begins = []
        for i in range(min(ps["vsize"], ps["rsize"]) // 12):
            b, e, u = struct.unpack_from("<III", self.data, ps["roff"] + i * 12)
            if b or e:
                self.funcs.append((self.image_base + b, self.image_base + e))
                self.begins.append(self.image_base + b)

    def va_to_off(self, va: int):
        rva = va - self.image_base
        for s in self.sections:
            if s["vaddr"] <= rva < s["vaddr"] + s["rsize"]:
                return s["roff"] + (rva - s["vaddr"]), s["name"]
        return None, None

    def va_section(self, va: int):
        rva = va - self.image_base
        for s in self.sections:
            if s["vaddr"] <= rva < s["vaddr"] + max(s["vsize"], s["rsize"]):
                return s["name"]
        return None

    def func_bounds(self, va: int):
        idx = bisect.bisect_right(self.begins, va) - 1
        if idx >= 0 and self.funcs[idx][0] <= va < self.funcs[idx][1]:
            return self.funcs[idx]
        return None

    def annotate_va(self, va: int):
        sec = self.va_section(va)
        if not sec:
            return None
        off, _ = self.va_to_off(va)
        if sec == ".rdata" and off is not None:
            # Check ASCII string
            end = self.data.find(b"\x00", off, min(len(self.data), off + 120))
            if end != -1 and end - off >= 3:
                raw = self.data[off:end]
                if all(0x20 <= b <= 0x7E for b in raw):
                    return f'"{raw.decode("ascii")}"'
            # Check float/double
            if off + 8 <= len(self.data):
                f32 = struct.unpack_from("<f", self.data, off)[0]
                f64 = struct.unpack_from("<d", self.data, off)[0]
                u32 = struct.unpack_from("<I", self.data, off)[0]
                return f".rdata {hex(va)} (u32={hex(u32)}, f32={f32:.5g}, f64={f64:.5g})"
        elif sec == ".data":
            if off is not None and off + 8 <= len(self.data):
                q = struct.unpack_from("<Q", self.data, off)[0]
                return f"DAT_{va:x} (.data, init={hex(q)})"
            return f"DAT_{va:x} (.bss)"
        elif sec == ".text":
            fb = self.func_bounds(va)
            if fb:
                return f"FUN_{fb[0]:x} (size={fb[1]-fb[0]})"
            return f".text+{hex(va - self.image_base)}"
        return f"{sec}:{hex(va)}"


RIP_RE = re.compile(r"\[rip ([+-]) (0x[0-9a-fA-F]+)\]")


def cmd_disasm(pe: PE64, args, compact: bool = False):
    cs = CapstoneX64()
    for spec in args:
        parts = spec.split(":")
        va = int(parts[0], 16)
        max_b = int(parts[1], 0) if len(parts) > 1 else 2048
        fb = pe.func_bounds(va)
        if fb:
            size = min(fb[1] - va, max_b)
            print(f"\n=== FUN_{fb[0]:x} @ {hex(va)} [{hex(fb[0])}..{hex(fb[1])}, total={fb[1]-fb[0]}B, showing={size}B] ===")
        else:
            size = min(256, max_b)
            print(f"\n=== {hex(va)} [no .pdata, showing={size}B] ===")
        off, sec = pe.va_to_off(va)
        if off is None:
            print("  <unmapped>")
            continue
        insns = cs.disasm(pe.data[off : off + size], va)
        in_switch = False
        for idx, (addr, isize, mnem, op) in enumerate(insns):
            if compact:
                if mnem == "call" and op.startswith("0x"):
                    t = int(op, 16)
                    if 0x1401ad000 <= t <= 0x1401b1600:
                        if not in_switch:
                            print(f"  {addr:012x}: ... [16-way coord transform switch -> {op}] ...")
                            in_switch = True
                        continue
                if in_switch:
                    # stay in switch while jumping back to merge or setting up next case lea rcx/rdx
                    if mnem in ("jmp", "lea", "mov") and idx + 1 < len(insns):
                        nm, nop = insns[idx + 1][2], insns[idx + 1][3]
                        if (nm == "call" and nop.startswith("0x") and 0x1401ad000 <= int(nop, 16) <= 0x1401b1600) or mnem == "jmp":
                            continue
                    in_switch = False
            note = ""
            m = RIP_RE.search(op)
            if m:
                sign = 1 if m.group(1) == "+" else -1
                disp = int(m.group(2), 16) * sign
                target = addr + isize + disp
                ann = pe.annotate_va(target)
                note = "  ; %s %s" % (hex(target), ann or "")
            elif mnem in ("call", "jmp") and op.startswith("0x"):
                tva = int(op, 16)
                fb2 = pe.func_bounds(tva)
                if fb2 and (not fb or not (fb[0] <= tva < fb[1])):
                    note = f"  ; FUN_{fb2[0]:x} ({fb2[1]-fb2[0]}B)"
            print(f"  {addr:012x}: {mnem:8s} {op:44s}{note}")


def cmd_callers(pe: PE64, target_va: int):
    ts = pe.sec_map[".text"]
    tb = pe.data[ts["roff"] : ts["roff"] + ts["rsize"]]
    tbase = pe.image_base + ts["vaddr"]
    hits = []
    # Scan for E8/E9 rel32
    for pos in range(len(tb) - 5):
        op = tb[pos]
        if op == 0xE8 or op == 0xE9:
            rel = struct.unpack_from("<i", tb, pos + 1)[0]
            if tbase + pos + 5 + rel == target_va:
                insn_va = tbase + pos
                fb = pe.func_bounds(insn_va)
                hits.append((insn_va, "call" if op == 0xE8 else "jmp", fb))
    print(f"Callers of {hex(target_va)}: {len(hits)}")
    for insn_va, kind, fb in hits[:80]:
        fstr = f"FUN_{fb[0]:x} ({fb[1]-fb[0]}B)" if fb else "no-pdata"
        print(f"  {hex(insn_va)} ({kind}) inside {fstr}")


def cmd_xref(pe: PE64, target_va: int):
    """Find all RIP-relative instructions in .text referencing target_va."""
    ts = pe.sec_map[".text"]
    tb = pe.data[ts["roff"] : ts["roff"] + ts["rsize"]]
    tbase = pe.image_base + ts["vaddr"]
    cs = CapstoneX64()
    hits = []
    # Fast byte check: find any 4-byte disp32 where insn_end + disp == target_va.
    # Instead of full disasm of 42MB, check ModRM with (b & 0xC7) == 0x05 preceded by common x64 opcodes!
    # Even simpler: scan for (modrm & 0xC7) == 0x05 and verify disp32 immediately after!
    # That's 100% exact for all 1-byte/2-byte opcodes without imm after disp, and also check imm8 (+1) and imm32 (+4)!
    modrm_re = re.compile(rb"[\x05\x0d\x15\x1d\x25\x2d\x35\x3d]")
    seen_funcs = []
    for m in modrm_re.finditer(tb):
        pos = m.start()
        if pos < 1 or pos + 5 > len(tb):
            continue
        disp = struct.unpack_from("<i", tb, pos + 1)[0]
        # Candidate instruction end offsets relative to pos+5: 0 (no imm), 1 (imm8), 4 (imm32)
        for extra in (0, 1, 4):
            if tbase + pos + 5 + extra + disp == target_va:
                # Verify by disassembling a tiny window starting 1..5 bytes before pos
                matched = None
                for back in range(1, min(6, pos + 1)):
                    start_pos = pos - back
                    insns = cs.disasm(tb[start_pos : start_pos + 15], tbase + start_pos, 1)
                    if insns:
                        a, sz, mnem, op = insns[0]
                        if a + sz == tbase + pos + 5 + extra:
                            rm = RIP_RE.search(op)
                            if rm:
                                sign = 1 if rm.group(1) == "+" else -1
                                d2 = int(rm.group(2), 16) * sign
                                if a + sz + d2 == target_va:
                                    matched = (a, mnem, op)
                                    break
                if matched:
                    a, mnem, op = matched
                    fb = pe.func_bounds(a)
                    hits.append((a, mnem, op, fb))
                    break
    # Deduplicate by insn address
    uniq = {}
    for h in hits:
        uniq[h[0]] = h
    res = sorted(uniq.values(), key=lambda x: x[0])
    print(f"RIP-relative xrefs to {hex(target_va)}: {len(res)}")
    for a, mnem, op, fb in res[:80]:
        fstr = f"FUN_{fb[0]:x} ({fb[1]-fb[0]}B)" if fb else "no-pdata"
        print(f"  {hex(a)}: {mnem:8s} {op:36s}  in {fstr}")


def cmd_bytes(pe: PE64, va: int, length: int):
    off, sec = pe.va_to_off(va)
    if off is None:
        print(f"{hex(va)}: unmapped ({pe.va_section(va)})")
        return
    buf = pe.data[off : off + length]
    print(f"Bytes @ {hex(va)} ({sec}, len={len(buf)}):")
    for i in range(0, len(buf), 16):
        chunk = buf[i : i + 16]
        hexs = " ".join(f"{b:02x}" for b in chunk)
        asc = "".join(chr(b) if 0x20 <= b <= 0x7E else "." for b in chunk)
        print(f"  {va+i:012x}: {hexs:<47s}  {asc}")


def main():
    cmd = sys.argv[1]
    pe = PE64()
    if cmd == "disasm":
        cmd_disasm(pe, sys.argv[2:], compact=False)
    elif cmd == "cdisasm":
        cmd_disasm(pe, sys.argv[2:], compact=True)
    elif cmd == "callers":
        cmd_callers(pe, int(sys.argv[2], 16))
    elif cmd == "xref":
        cmd_xref(pe, int(sys.argv[2], 16))
    elif cmd == "bytes":
        cmd_bytes(pe, int(sys.argv[2], 16), int(sys.argv[3], 0))
    else:
        print("Unknown cmd:", cmd)


if __name__ == "__main__":
    main()
