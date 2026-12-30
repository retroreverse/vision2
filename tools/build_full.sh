#!/usr/bin/env bash
# Full rebuild of VISION.EXE + VISION.OVR from src/ with TP 6.0 (1990) under emu2.
# Usage: tools/build_full.sh [outdir]   (default build/full)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${1:-$ROOT/build/full}"
TP=<toolchains>/tp60-1990
EMU2=<workspace>/tools/emu2/emu2
rm -rf "$OUT"; mkdir -p "$OUT"
cp "$ROOT"/src/* "$OUT"/
cp "$TP/TPC.EXE" "$TP/TURBO.TPL" "$OUT"/
cd "$OUT"
rm -f vision.exe vision.ovr vision.map VISION.EXE VISION.OVR VISION.MAP
MAP="${MAP:-/GS}"   # /GS segments; MAP=/GD for publics + line numbers
OPTS="/B $MAP"' /L /$A- /$F+ /$O+ /$V- /$R- /$S- /$I- /$B+'
"$EMU2" TPC.EXE $OPTS VISION.PAS > tpc.log 2>&1 || true
tail -5 tpc.log
ls -la vision.exe vision.ovr 2>/dev/null || ls -la VISION.EXE VISION.OVR
