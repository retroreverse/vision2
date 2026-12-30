#!/usr/bin/env python3
"""Generate re/dseg.toml from a /GD map of the byte-identical rebuild.

Every DGROUP public in the map becomes a [[global]].  The owning unit and declared type are
looked up in the `interface` var/const sections of src/*.PAS (first unit, in link order, that
declares the name); size is the distance to the next DGROUP public (exact for the last
variable of a unit only up to that unit's alignment padding, hence the comment).

usage: tools/gen_dseg.py [MAP] [OUT]   (default build/full_gd/vision.map -> re/dseg.toml)
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, "<workspace>/profiles/turbo-pascal/tools")
import tpmap  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
mp = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "build/full_gd/vision.map"
out = Path(sys.argv[2]) if len(sys.argv) > 2 else ROOT / "re/dseg.toml"

mf = tpmap.MapFile.parse(mp.read_text(errors="replace"))
dseg = mf.data_segment()
pubs = sorted((p for p in mf.publics if p.seg == dseg.para), key=lambda p: p.off)

# unit link order from the map (code segments), then interface declarations
order = [s.name.upper() for s in mf.code_segments()]
decl = {}  # NAME -> (unit, type)
units_src = {}
for f in sorted((ROOT / "src").glob("*.PAS")):
    txt = f.read_text(encoding="latin-1")
    m = re.search(r"^\s*unit\s+(\w+)\s*;", txt, re.I | re.M)
    if not m:
        units_src["VISION"] = txt if f.stem.upper() == "VISION" else units_src.get("VISION", "")
        continue
    units_src[m.group(1).upper()] = txt
for u in order + [u for u in units_src if u not in order]:
    txt = units_src.get(u)
    if not txt:
        continue
    m = re.search(r"\binterface\b(.*?)\bimplementation\b", txt, re.I | re.S)
    body = m.group(1) if m else (txt if u == "VISION" else "")
    body = re.sub(r"\{[^}]*\}|\(\*.*?\*\)", " ", body, flags=re.S)
    # drop routine headers (parameter lists) and record bodies so only var/const names remain
    body = re.sub(r"\b(procedure|function)\b[^;]*?(\((?:[^()]|\([^()]*\))*\))?[^;]*;", " ", body, flags=re.I | re.S)
    body = re.sub(r"\brecord\b.*?\bend\b", "record", body, flags=re.I | re.S)
    body = re.sub(r"\((?:[^()]|\([^()]*\))*\)", "()", body)
    for vm in re.finditer(r"((?:\w+\s*,\s*)*\w+)\s*:\s*([^;=]+?)\s*[;=]", body):
        tname = " ".join(vm.group(2).split())
        for n in vm.group(1).split(","):
            n = n.strip().upper()
            if n and n not in decl:
                decl[n] = (u, tname)

SIMPLE = {"BYTE": 1, "BOOLEAN": 1, "CHAR": 1, "SHORTINT": 1, "INTEGER": 2, "WORD": 2,
          "LONGINT": 4, "POINTER": 4, "REAL": 6, "TEXT": 256, "FILE": 128,
          "SSTR": 16, "MSTR": 31, "LSTR": 81, "STRING": 256, "ANYSTR": 256}


def type_size(t):
    t = t.strip().upper()
    if t in SIMPLE:
        return SIMPLE[t]
    m = re.fullmatch(r"STRING\s*\[\s*(\d+)\s*\]", t)
    if m:
        return int(m.group(1)) + 1
    if t.startswith("FILE OF"):
        return 128
    return None


data_end = dseg.length if hasattr(dseg, "length") else None
entries = []
for i, p in enumerate(pubs):
    nxt = pubs[i + 1].off if i + 1 < len(pubs) else (data_end or p.off + 2)
    unit, typ = decl.get(p.name.upper(), ("", "?"))
    if ":" in typ or len(typ) > 40:
        typ = "?"
    gap = max(nxt - p.off, 1)
    ts = type_size(typ)
    if ts is not None and ts <= gap:
        size, note = ts, ""
    else:
        size, note = gap, "size = gap to next public"
    entries.append(tpmap.DSegEntry(offset=p.off, name=p.name, pascal_type=typ,
                                   size=size, unit=unit, comment=note))
# a public lying between two publics of the same unit belongs to that unit (TP lays out each
# unit's typed consts / vars contiguously)
for i, e in enumerate(entries):
    if e.unit:
        continue
    prev = next((x.unit for x in reversed(entries[:i]) if x.unit), "")
    nxt = next((x.unit for x in entries[i + 1:] if x.unit), "")
    if prev and prev == nxt:
        e.unit = prev
        e.comment = (e.comment + "; " if e.comment else "") + "unit inferred from neighbours"
tpmap.save_dseg(str(out), entries)
print(f"{len(entries)} DGROUP globals -> {out}  ({sum(1 for e in entries if e.unit)} with unit)")
