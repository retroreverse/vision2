# ViSiON/2 BBS v0.84 Beta B (1994-04-17)

## What This Is

Complete, byte-exact 16-bit MS-DOS Turbo Pascal source reconstruction of **ViSiON/2 BBS v0.84 Beta B** (1994-04-17), a classic 1990s ANSI/DOS bulletin board system. The rebuilt `VISION.EXE` and `VISION.OVR` are 100% SHA-256 bit-identical to the original 1994 release.

## Repository Layout

- `src/` — Reconstructed Turbo Pascal 6.0 source files (`.PAS` / `.INC`) and linked `.OBJ` helpers (`CRC32.OBJ`, `FASTTTT5.OBJ`, `FOSSIL.OBJ`, `PCL4PLIB.OBJ`, `SCRN.OBJ`, `WINTTT5.OBJ`).
- `BUILD.BAT` — Standalone MS-DOS / FreeDOS / DOSBox build script (outputs to `BUILD\`).
- `docs/` — Reconstruction documentation (`BETA_TO_84B_CHANGES.md`, `LINEAGE_MAP.md`).
- `re/` — Reverse-engineering metadata (`units.toml`, `symbols.toml`, `dseg.toml`).
- `exhume.toml` & `matched.txt` — Automated verification configuration and matched unit list.

## Toolchain
- **Compiler:** Borland Turbo Pascal 6.0 (1990 release, `TPC.EXE` + `TURBO.TPL`)
- **Switches:** `/B /GS /GP /L /$A- /$F+ /$O+ /$V- /$R- /$S- /$I- /$B+`

## Building Under DOS
Ensure Turbo Pascal 6.0 (`TPC.EXE` and `TURBO.TPL`) is on your `PATH` (or set `TPC=C:\TP6\TPC.EXE`), then run from this directory:

```dos
BUILD.BAT
```

Outputs are written to `BUILD\VISION.EXE` and `BUILD\VISION.OVR` (or pass a custom output directory: `BUILD.BAT OUT`).

## Verification (`cmp -s 0`)
Both rebuilt binaries are 100% SHA-256 bit-identical to the original 1994-04-17 release:

| Binary | Size | SHA-256 | Status |
|---|---:|---|---|
| `VISION.EXE` | 135,856 B | `04365fdbec927492a2375420719a831a9b34bed0c17c8d887a8356526410a6cb` | **Byte-exact (`cmp -s 0`)** |
| `VISION.OVR` | 370,842 B | `ce488b60afd74e5fc6f3e5befbd0374a664cd2be21cada69ff5ec0004154fde6` | **Byte-exact (`cmp -s 0`)** |

## Documentation
- [docs/BETA_TO_84B_CHANGES.md](docs/BETA_TO_84B_CHANGES.md)
- [docs/LINEAGE_MAP.md](docs/LINEAGE_MAP.md)

## Running the Rebuilt Binaries

The original DOS distribution archive (`v284betb.zip` (490,727 B)) is attached to this repository's **GitHub Releases** so you have all default menus, data files, ANSI screens, and documentation needed to run the BBS. Extract the original archive into a DOS / DOSBox directory and replace the `.EXE` / `.OVR` files with the freshly compiled binaries from `BUILD\`.

## Lineage & Source Provenance

- **BBS Lineage:** Forum-PC lineage (`Forum-PC 2.1 / 2.5 -> ViSiON/2`)
- **Surviving Original / Donor Source:** Earlier released ViSiON/2 source (`vis2orig`, `ViSiON/2 0.83`) plus ancestor source (`Forum 2.1`, `Forum 2.50`)
- **Original vs. Reconstructed Coverage:** 61 / 84 units (**72.6%**) match surviving earlier ViSiON/2 / Forum-lineage source; the remaining 23 / 84 units (**27.4%**) were reconstructed directly from the v0.84 Beta B binary (see [`docs/LINEAGE_MAP.md`](docs/LINEAGE_MAP.md) for the full unit-by-unit breakdown).

## Preservation & Rights Disclaimer

I claim **no ownership, copyright, or rights of any kind** over this software or this reconstructed source code. All rights remain with the original author(s) and rights holder(s).

This full decompilation is shared solely for historical preservation, education, bug fixing, and keeping decades-old software running on modern systems where the original source code is no longer publicly available. With modern LLMs, anyone can already decompile legacy binaries like this on their own—by sharing the finished reconstruction, I hope to save others from repeating the exact same compute-heavy experiments, wasting time, money, and electricity, and driving up power and GPU prices for everyone else.

- **If you are the original rights holder and lost your source code:** You are completely free to take this reconstruction and make it your own.
- **If you are the original rights holder and do not want this code hosted here:** Please contact me and I will gladly remove the reconstructed source code right away. If removed, I will replace it with a deterministic decompiler and script pipeline so that anyone who already owns an original binary can regenerate the code locally without needing an LLM—avoiding the wasted power, money, time, and hardware/energy cost of repeating the work.
