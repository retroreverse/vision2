#!/usr/bin/env python3
"""Regenerate re/symbols.toml from the /GD map of the byte-identical rebuild.

One [[symbol]] per map public in each unit's code segment (interface routines + the unit
initialisation block `@`).  Size = distance to the next public, and for the last routine the
unit's exact code length (map segment length for resident units, FBOV code_size for overlays),
so no alignment padding is counted.  Overlay routines also get their stub thunk offset.

usage: tools/gen_symbols.py [MAP] [OUT]   (default build/full_gd/vision.map -> re/symbols.toml)
"""
import sys
import tomllib
from pathlib import Path

sys.path.insert(0, "<workspace>/profiles/turbo-pascal/tools")
import tpimage  # noqa: E402
import tpmap  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
mp = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "build/full_gd/vision.map"
out = Path(sys.argv[2]) if len(sys.argv) > 2 else ROOT / "re/symbols.toml"

mf = tpmap.MapFile.parse(mp.read_text(errors="replace"))
units = tomllib.loads((ROOT / "re/units.toml").read_text())["unit"]
exe = (ROOT / "original/VISION.EXE").read_bytes()
ovr = (ROOT / "original/VISION.OVR").read_bytes()
ovls, errs = tpimage.parse_fbov(exe, ovr)
assert not errs, errs
ovl_by_seg = {o.stub_segment: o for o in ovls}
seglen = {s.para: s.length for s in mf.code_segments() if s.length}

syms = []
for u in units:
    if u["kind"] == "rtl":
        continue
    para = u["segment"]
    ovl = ovl_by_seg.get(para) if u["kind"] == "overlay" else None
    end = ovl.code_size if ovl else seglen.get(para, u["size"])
    pubs = mf.publics_in_segment(para)
    for i, p in enumerate(pubs):
        nxt = pubs[i + 1].off if i + 1 < len(pubs) else end
        is_init = p.name == "@"
        name = f"{u['id'].lower()}_init" if is_init else p.symbol
        stub = None
        if ovl:
            stub = next((e.stub_offset for e in ovl.entries if e.code_offset == p.off), None)
        syms.append(tpmap.SymbolEntry(unit=u["id"], name=name, offset=p.off, size=nxt - p.off,
                                      level="L0", is_init=is_init, stub_offset=stub))
tpmap.save_symbols(str(out), syms)
print(f"{len(syms)} symbols in {len({s.unit for s in syms})} units -> {out}")
