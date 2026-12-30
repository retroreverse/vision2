#!/usr/bin/env python3
"""Per-unit comparison of a rebuilt VISION.EXE/.OVR against original/.

Resident units are located via the rebuilt .MAP (rebuild) and re/units.toml (original).
Overlays are paired by FBOV order.  Segment words on MZ / FBOV relocations are normalised to
the name of the segment they point at, so pure layout shifts do not show up as diffs.

usage: tools/cmpunits.py [BUILD_DIR] [-v UNIT]   (default build/full)
"""
import re
import struct
import sys
import tomllib
from pathlib import Path

sys.path.insert(0, "<workspace>/profiles/turbo-pascal/tools")
import tpimage  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent


def load_map(path):
    segs = []
    for line in Path(path).read_text(errors="replace").splitlines():
        m = re.match(r"\s*([0-9A-F]{5})H\s+([0-9A-F]{5})H\s+([0-9A-F]{5})H\s+(\S+)\s+(\S+)", line)
        if m:
            segs.append((int(m[1], 16), int(m[3], 16), m[4], m[5]))
    return segs


def layout_from_map(path):
    res = {}  # name -> (para, length)
    stubs = {}  # name -> para (overlay stubs)
    dgroup = None
    for start, length, name, cls in load_map(path):
        if cls == "DATA":
            dgroup = start >> 4
        elif cls == "CODE" and length:
            res[name] = (start >> 4, length)
    return res, dgroup


def layout_from_units():
    u = tomllib.loads((ROOT / "re/units.toml").read_text())["unit"]
    res = {}
    for x in u:
        if x["kind"] != "overlay":
            res[x["id"]] = (x["segment"], x["size"])
    return res


def seg_namer(layout, dgroup):
    paras = sorted((p, n) for n, (p, _) in layout.items())

    def name(v):
        if v == dgroup:
            return "DGROUP"
        for p, n in paras:
            if p == v:
                return n
        return f"?{v:04x}"
    return name


def norm(code, reloc_offs, namer, base=0):
    toks = []
    i = 0
    rel = set(reloc_offs)
    while i < len(code):
        if i in rel and i + 2 <= len(code):
            toks.append(namer(struct.unpack_from("<H", code, i)[0]))
            i += 2
        else:
            toks.append(code[i])
            i += 1
    return toks


def main():
    args = sys.argv[1:]
    verbose = None
    if "-v" in args:
        k = args.index("-v")
        verbose = args[k + 1].upper()
        del args[k:k + 2]
    bdir = Path(args[0]) if args else ROOT / "build/full"
    exe_a = (bdir / "vision.exe").read_bytes()
    ovr_a = (bdir / "vision.ovr").read_bytes()
    exe_b = (ROOT / "original/VISION.EXE").read_bytes()
    ovr_b = (ROOT / "original/VISION.OVR").read_bytes()
    print(f"EXE identical: {exe_a == exe_b}   ({len(exe_a)} vs {len(exe_b)})")
    print(f"OVR identical: {ovr_a == ovr_b}   ({len(ovr_a)} vs {len(ovr_b)})")

    lay_a, dg_a = layout_from_map(bdir / "vision.map")
    lay_b = layout_from_units()
    # original: stub segments for overlay units are not resident units; derive from units.toml
    ub = tomllib.loads((ROOT / "re/units.toml").read_text())["unit"]
    for x in ub:
        if x["kind"] == "overlay":
            lay_b[x["id"]] = (x["segment"], 0)
    dg_b = 0x1C24
    mza, mzb = tpimage.MZImage.parse(exe_a), tpimage.MZImage.parse(exe_b)
    na, nb = seg_namer(lay_a, dg_a), seg_namer(lay_b, dg_b)

    def rel_in(mz, para, length):
        lo, hi = para * 16, para * 16 + length
        out = []
        for p in mz.relocs:
            if lo <= p < hi:
                out.append(p - lo)
        return out

    ovl_names = {x["segment"]: x["id"] for x in ub if x["kind"] == "overlay"}
    print("\n== resident ==")
    bad = 0
    for name, (pa, la) in sorted(lay_a.items(), key=lambda t: t[1][0]):
        if name not in lay_b or name in ovl_names.values():
            continue
        pb, lb = lay_b[name]
        ca = mza.image[pa * 16:pa * 16 + la]
        cb = mzb.image[pb * 16:pb * 16 + la]
        ta = norm(ca, rel_in(mza, pa, la), na)
        tb = norm(cb, rel_in(mzb, pb, la), nb)
        size_a = (la + 15) & ~15
        nd = sum(1 for x, y in zip(ta, tb) if x != y)
        if nd or size_a != lb or verbose == name:
            bad += 1
            print(f"  {name:10s} rebuilt {la:#06x} (pad {size_a:#06x}) orig-slot {lb:#06x}  diffs={nd}")
            if verbose == name:
                pos = 0
                shown = 0
                for x, y in zip(ta, tb):
                    if x != y and shown < 80:
                        print(f"     tok {pos:#06x}: rebuilt={x!r} orig={y!r}")
                        shown += 1
                    pos += 1
    print(f"  ({bad} resident units differ)")

    ova, ea = tpimage.parse_fbov(exe_a, ovr_a)
    ovb, eb = tpimage.parse_fbov(exe_b, ovr_b)
    if ea or eb:
        print("FBOV errors", ea, eb)
    print("\n== overlays ==")
    stubname_a = {p: n for n, (p, _) in lay_a.items()}
    bad = 0
    for a, b in zip(ova, ovb):
        nm = ovl_names.get(b.stub_segment, "?")
        ta = norm(a.code, a.fixups, na)
        tb = norm(b.code, b.fixups, nb)
        nd = sum(1 for x, y in zip(ta, tb) if x != y) + abs(len(ta) - len(tb))
        ents = [e.code_offset for e in a.entries] == [e.code_offset for e in b.entries]
        if nd or a.code_size != b.code_size or not ents or verbose == nm:
            bad += 1
            print(f"  OVL{b.index:02d} {nm:10s} size {a.code_size:#06x} vs {b.code_size:#06x} "
                  f"({b.code_size - a.code_size:+d})  diffs={nd} entries_same={ents}")
            if verbose == nm:
                shown = 0
                for pos, (x, y) in enumerate(zip(ta, tb)):
                    if x != y and shown < 80:
                        print(f"     tok {pos:#06x}: rebuilt={x!r} orig={y!r}")
                        shown += 1
                print("     entries a:", [hex(e.code_offset) for e in a.entries])
                print("     entries b:", [hex(e.code_offset) for e in b.entries])
    print(f"  ({bad}/{len(ovb)} overlays differ)")


if __name__ == "__main__":
    main()
