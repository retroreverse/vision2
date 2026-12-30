#!/usr/bin/env python3
"""Dump one unit's code bytes (original + rebuilt) to OUTDIR/<name>.{orig,new}.bin
usage: tools/dumpunit.py NAME OUTDIR [BUILD_DIR]"""
import sys, tomllib
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
sys.path.insert(0, "<workspace>/profiles/turbo-pascal/tools")
import tpimage, cmpunits
ROOT = Path(__file__).resolve().parent.parent
name, out = sys.argv[1].upper(), Path(sys.argv[2])
bdir = Path(sys.argv[3]) if len(sys.argv) > 3 else ROOT / "build/full"
ub = tomllib.loads((ROOT / "re/units.toml").read_text())["unit"]
u = next(x for x in ub if x["id"] == name)
ea, oa = (bdir / "vision.exe").read_bytes(), (bdir / "vision.ovr").read_bytes()
eb, ob = (ROOT / "original/VISION.EXE").read_bytes(), (ROOT / "original/VISION.OVR").read_bytes()
if u["kind"] == "overlay":
    ova, _ = tpimage.parse_fbov(ea, oa); ovb, _ = tpimage.parse_fbov(eb, ob)
    i = next(k for k, o in enumerate(ovb) if o.stub_segment == u["segment"])
    a, b = ova[i].code, ovb[i].code
    ra, rb = ova[i].fixups, ovb[i].fixups
    print("entries new:", [hex(e.code_offset) for e in ova[i].entries])
    print("entries org:", [hex(e.code_offset) for e in ovb[i].entries])
else:
    lay, _ = cmpunits.layout_from_map(bdir / "vision.map")
    pa, la = lay[name]
    ma, mb = tpimage.MZImage.parse(ea), tpimage.MZImage.parse(eb)
    a = ma.image[pa*16:pa*16+la]
    b = mb.image[u["segment"]*16:u["segment"]*16+u["size"]]
    ra = [p - pa*16 for p in ma.relocs if pa*16 <= p < pa*16+la]
    rb = [p - u["segment"]*16 for p in mb.relocs if u["segment"]*16 <= p < u["segment"]*16+u["size"]]
import os
if os.environ.get("ZERO_RELOCS"):
    a, b = bytearray(a), bytearray(b)
    for r in ra:
        a[r:r+2] = b"\0\0"[:len(a[r:r+2])]
    for r in rb:
        b[r:r+2] = b"\0\0"[:len(b[r:r+2])]
(out / f"{name}.new.bin").write_bytes(a); (out / f"{name}.orig.bin").write_bytes(b)
print(name, len(a), len(b))
