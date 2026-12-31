#!/usr/bin/env python3
"""Portable build driver for this DOS BBS reconstruction.

Runs BUILD.BAT via DOSBox Staging (or prints instructions for native MS-DOS/FreeDOS).
Environment overrides:
    DOSBOX   Path to dosbox-staging binary (default: dosbox-staging on PATH)
    TP_DIR   Path to Turbo Pascal toolchain directory (must contain TPC.EXE, TURBO.TPL)
"""
import argparse
import os
import shutil
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent


def main() -> int:
    ap = argparse.ArgumentParser(description="Build this DOS BBS via BUILD.BAT")
    ap.add_argument("--dosbox", default=os.environ.get("DOSBOX", "dosbox-staging"))
    ap.add_argument("--tp-dir", default=os.environ.get("TP_DIR", os.environ.get("TP70", "")))
    ap.add_argument("--out", default="BUILD", help="Output subdirectory (default: BUILD)")
    args = ap.parse_args()

    if not args.tp_dir or not Path(args.tp_dir).is_dir():
        print("Set TP_DIR (or TP70) to your Turbo Pascal toolchain directory, or run BUILD.BAT directly under DOS.", file=sys.stderr)
        return 2

    dosbox = shutil.which(args.dosbox) or args.dosbox
    if not shutil.which(dosbox) and not Path(dosbox).is_file():
        print(f"DOSBox executable not found: {dosbox}", file=sys.stderr)
        return 2

    cmd = [
        dosbox, "-noprimaryconf", "-nolocalconf",
        "-c", f"mount c {HERE}",
        "-c", f"mount t {Path(args.tp_dir).resolve()}",
        "-c", "set PATH=T:\;T:\BIN;%PATH%",
        "-c", "c:",
        "-c", f"call BUILD.BAT {args.out}",
        "-c", "exit",
    ]
    env = os.environ.copy()
    env.setdefault("SDL_VIDEODRIVER", "dummy")
    env.setdefault("SDL_AUDIODRIVER", "dummy")
    r = subprocess.run(cmd, env=env)
    return r.returncode


if __name__ == "__main__":
    sys.exit(main())
