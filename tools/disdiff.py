#!/usr/bin/env python3
"""Instruction-level diff of a unit (rebuilt vs original), via objdump i8086.
usage: tools/disdiff.py UNIT [--ctx N] [--range NEWLO NEWHI]   (dumps via dumpunit into scratch)"""
import difflib, re, subprocess, sys, tempfile, os
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent
args = sys.argv[1:]
ctx = 3
if '--ctx' in args:
    k = args.index('--ctx'); ctx = int(args[k+1]); del args[k:k+2]
unit = args[0].upper()
bdir = args[1] if len(args) > 1 else str(ROOT / 'build/full')
tmp = Path(os.environ.get('DISDIFF_TMP', tempfile.gettempdir())) / 'disdiff'
tmp.mkdir(parents=True, exist_ok=True)
subprocess.run([sys.executable, str(ROOT/'tools/dumpunit.py'), unit, str(tmp), bdir], check=True, stdout=subprocess.DEVNULL, env=dict(os.environ, ZERO_RELOCS='1'))

def dis(path):
    out = subprocess.run(['objdump','-D','-b','binary','-m','i8086','-M','intel',str(path)],
                         capture_output=True, text=True).stdout
    rows = []
    for line in out.splitlines():
        m = re.match(r'\s*([0-9a-f]+):\t([0-9a-f ]+)\t(.*)', line)
        if not m: continue
        off = int(m[1],16); txt = re.sub(r'\s+', ' ', m[3]).strip()
        norm = re.sub(r'\b(call|j\w+|loop\w*)\s+0x[0-9a-f]+', r'\1 L', txt)
        rows.append((off, m[2].strip(), txt, norm))
    return rows
a = dis(tmp/f'{unit}.new.bin'); b = dis(tmp/f'{unit}.orig.bin')
sm = difflib.SequenceMatcher(None, [r[3] for r in a], [r[3] for r in b], autojunk=False)
for tag, i1, i2, j1, j2 in sm.get_opcodes():
    if tag == 'equal': continue
    print(f'@@ new {a[i1][0] if i1<len(a) else -1:#06x} / orig {b[j1][0] if j1<len(b) else -1:#06x}  ({tag})')
    for r in a[max(0,i1-ctx):i1]: print(f'   {r[0]:04x}        {r[2]}')
    for r in a[i1:i2]: print(f' - {r[0]:04x}        {r[2]}')
    for r in b[j1:j2]: print(f' +        {r[0]:04x} {r[2]}')
    for r in a[i2:i2+ctx]: print(f'   {r[0]:04x}        {r[2]}')
