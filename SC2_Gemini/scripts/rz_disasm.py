#!/usr/bin/env python3
"""
Fast batch disassembler wrapper around Homebrew Rizin + PE64 .pdata exact function bounds.
Usage:
  python3 rz_disasm.py out.asm Name1:0x1408b9480 Name2:0x1408b9870 ...
"""
import bisect
import os
import struct
import subprocess
import sys
import tempfile

TARGET = "/Volumes/新加卷/StarCraft II/Versions/Base96242/SC2_x64.exe"
RIZIN = "/opt/homebrew/bin/rizin"


def load_pdata(path):
    with open(path, "rb") as f:
        data = f.read()
    pe_off = struct.unpack_from("<I", data, 0x3C)[0]
    opt_size = struct.unpack_from("<H", data, pe_off + 20)[0]
    image_base = struct.unpack_from("<Q", data, pe_off + 24 + 24)[0]
    nsec = struct.unpack_from("<H", data, pe_off + 6)[0]
    sec_off = pe_off + 24 + opt_size
    pdata = None
    for i in range(nsec):
        s = sec_off + i * 40
        name = data[s : s + 8].rstrip(b"\x00").decode("latin1")
        vsize, vaddr, rsize, roff = struct.unpack_from("<IIII", data, s + 8)
        if name == ".pdata":
            pdata = (vsize, roff, rsize)
            break
    funcs, begins = [], []
    for i in range(min(pdata[0], pdata[2]) // 12):
        b, e, u = struct.unpack_from("<III", data, pdata[1] + i * 12)
        if b or e:
            funcs.append((image_base + b, image_base + e))
            begins.append(image_base + b)
    return funcs, begins


def main():
    out_path = sys.argv[1]
    specs = sys.argv[2:]
    funcs, begins = load_pdata(TARGET)

    lines = ["e scr.color=0", "e asm.bytes=false"]
    for spec in specs:
        if ":" in spec:
            name, addr_s = spec.split(":", 1)
        else:
            name, addr_s = spec, spec
        va = int(addr_s, 16)
        idx = bisect.bisect_right(begins, va) - 1
        size = 256
        bounds_note = "no-pdata"
        if idx >= 0 and funcs[idx][0] <= va < funcs[idx][1]:
            fstart, fend = funcs[idx]
            size = min(fend - va, 3072)  # cap at 3KB per func unless sliced
            bounds_note = f"{hex(fstart)}..{hex(fend)} (len={fend-fstart})"
        lines.append(f"?e === {name} @ {hex(va)} [{bounds_note}] ===")
        lines.append(f"s {hex(va)}")
        lines.append(f"pD {size}")

    with tempfile.NamedTemporaryFile("w", suffix=".rz", delete=False) as tf:
        tf.write("\n".join(lines) + "\n")
        rz_script = tf.name

    try:
        res = subprocess.run(
            [RIZIN, "-q", "-e", "bin.relocs.apply=false", "-e", "bin.strings=false", "-i", rz_script, TARGET],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            check=True,
        )
        with open(out_path, "w") as out:
            out.write(res.stdout)
        print(f"Wrote {len(res.stdout.splitlines())} lines -> {out_path}")
    finally:
        os.unlink(rz_script)


if __name__ == "__main__":
    main()
