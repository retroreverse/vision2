#!/usr/bin/env bash
# Stage build/toolchain/ = TP 6.0 (1990) TPC.EXE + TURBO.TPL + the precompiled third-party
# TPUs from src/ (PAVT150, PAVTIO, PAVTSND, MNET, SWAPUNIT, ...).  exhume.toml points
# [toolchain] home here because the profile's full-rebuild gate (tprebuild, `gate.py exact`)
# stages only .PAS/.INC/.OBJ from src/, not precompiled .TPU files.  They depend only on the
# RTL (SYSTEM/DOS/CRT) and each other, so match.py's padded Pass B is unaffected.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TP=<toolchains>/tp60-1990
OUT="$ROOT/build/toolchain"
rm -rf "$OUT"; mkdir -p "$OUT"
cp "$TP/TPC.EXE" "$TP/TURBO.TPL" "$OUT"/
for f in "$ROOT"/src/*.TPU; do
  b=$(basename "$f" | tr a-z A-Z)
  # a .TPU with a .PAS beside it (MULAWARE: the stale vis2orig "MulAware 3.12") is built from source
  [ -f "$ROOT/src/${b%.TPU}.PAS" ] && continue
  cp "$f" "$OUT/$b"
done
ls "$OUT"
