# vis2orig (1994-04-10) → ViSiON/2 v0.84 Beta B (1994-04-17)

These are the source changes between the `vis2orig` beta source (commit `528db62`) and the
shipped `VISION2__v284betb.zip` binaries. With them applied, `src/` rebuilds both files
byte-for-byte:

| file | size | SHA-256 (rebuild = original) |
|---|---:|---|
| `VISION.EXE` | 135,856 | `04365fdbec927492a2375420719a831a9b34bed0c17c8d887a8356526410a6cb` |
| `VISION.OVR` | 370,842 | `ce488b60afd74e5fc6f3e5befbd0374a664cd2be21cada69ff5ec0004154fde6` |

To reproduce: run `tools/build_full.sh`, then `cmp build/full/vision.exe original/VISION.EXE`
and `cmp build/full/vision.ovr original/VISION.OVR`. `tools/cmpunits.py` reports per unit and
treats relocated segment words as names: 0/33 resident and 0/47 overlay units differ.

Exhume runs the same check through its own tools. First run `tools/stage_toolchain.sh`, then
`EXHUME_CONFIG=exhume.toml python3 tools/gate.py exact` from the dedos repo. It prints
`EXACT REBUILD MATCHES`.

`match.py --all` compiles all 75 source units. 27 units match as a whole, and 477 of 585
routines match. Every remaining DIFF is a limitation of the per-unit checker, not a source
difference; the full rebuild above is identical. The checker links a small driver program, so
addresses differ from the real program, and the failures are of these kinds:

- "DGROUP global unresolved": private implementation-section globals don't appear in the
  `/GD` map, so `re/dseg.toml` can't name them.
- RTL globals (`Output` = DS:AC10) and early-unit globals don't move under Pass B padding, so
  they are classed as constants.
- Some displacements fit in disp8 in the driver but need disp16 in the real program.

For the same reason `gate.py check` reports FAIL (48 units).

## Compiler and options

TP 6.0 `TPC.EXE` (69,214 B, 1990-10-23), run as
`TPC /B /L /$A- /$F+ /$O+ /$V- /$R- /$S- /$I- /$B+ VISION.PAS`.

- **`/$B+` (complete boolean evaluation), not `/$B-`.** Most units set `{$B-}` in their header
  line, so the command-line switch only reaches the units that don't: GENERAL, VIDEO, OVRCALL
  (and some others with no multi-term boolean expressions). Those three match only with `$B+`.
  Their only code differences from the vis2orig build come from this switch, with no source
  edit: GENERAL `VALU` (`(r<=32767.0) and (r>=-32767.0)`, +15 B), VIDEO `XYSTRING` (+35 B), and
  the OVRCALL init block (`(OvrResult<>OvrOK) and cfg.UseEMS`, +4 B). The binary can't tell a
  global `/$B+` apart from a `{$B+}` added to each of those three files. A global switch needs
  no source edits, so that's the setting used here.
- `/$A-` (byte alignment) is required, as already established.
- `/L` (link buffer on disk). Without it, TPC under emu2 stops at link time with
  `Error 1: Out of memory`. It has no effect on the output bytes.

## Source changes

Columns: unit, routine (original offset), change. Size deltas compare a TP6 build of vis2orig
with the same options against 0.84b.

### Version strings / config version

| unit | where | change |
|---|---|---|
| GENTYPES | consts | `VersionNum '0.84'`→`'0.84b'`; new untyped const `VisVer = 'vo.84b'` (name not recoverable; only its value is in the binary); `ThisVersionCode 69`→`84`; `LastBaud b57600`→`b115200` |
| CONFIGRT | `READCFG`/`RightVer` | new first line `If Cfg.VersionCode = 69 Then Cfg.VersionCode := ThisVersionCode;`, so a CONFIG.BBS from the 0.84 beta is accepted (+12 B) |
| INIT (OVL00) | init block | `RegMe := 'ViSiON/2 '+VisVer+' can be registered…'` (was literal `vo.72`, +1 B) |
| LINEEDIT (OVL42) | editor banner | only the folded `VersionNum` string grows to `0.84b` (+1 B) |
| MESS4 (OVL34) | `PROCESSREP`/`Create_Control` | CONTROL.DAT line 2 is now `Writeln(F,'ViSiON/2 ',VisVer,' (C) Ruthless Enterprises 1992')` (was literal `vo.72`). With the FidoSig change below, the overlay is +29 B |
| MESS0 (OVL38) | `FidoSig` const | `'--- ViSiON/2 FidoLink v2.0'`→`v2.1`. The tear line in BULLETIN, MESS4 and MESS0 picks it up |

### 115,200 baud / high-speed CONNECT strings

| unit | where | change |
|---|---|---|
| WAITCALL (OVL02) | `ReceiveCall` | four new tests after `'16'`: `Pos('115')`→`b115200`, `Pos('216')`, `Pos('24000')`, `Pos('288')`→`b38400` |
| WAITCALL | `ReceiveCall` LockDTE chain | `… Else If BaudRate = 115200 Then BaudRate := Cfg.LockRate[9]` |
| FOSSIL | `SET_FOSSIL` (0x0000) | exit test becomes `((LockDTE) and (DefBaudRate = 57600)) or (DefBaudRate = 115200)` (+15 B) |
| FILEXFER (OVL18) | `AllowBaud` | changes only through `LastBaud = b115200`. One byte differs at overlay offset 0x04F5 (`cmp [bp-4],8`→`9`) |

### "Real Names" message bases

0.84b reuses the existing `BoardRec.Echo` byte (the old "NET ID Number") as a Real-Names flag,
1 = on. `BoardRec`'s layout is unchanged. Net-ness is now tested through `EchoType > 0`.

| unit | where | change |
|---|---|---|
| MESS0 (OVL38) | `MAKEBOARD` (0x0911) | after the net questions: `WriteStr(^P'Use Real Names? !'); If Yes Then Echo := 1;` |
| MESS0 | `HAVEACCESS` (0x0FE9) | `If curboard.echo>0` → `If curboard.echotype>0` (No_Net users are kept out of net subs). With the line above, the overlay is +53 B |
| MESSSYS0 (OVL31) | `EDITBOARD` (0x0F43) | screen line J becomes `] Real Names......: Yes/No`, chosen by `Echo = 1`. Key `J` now toggles: `Inc(Echo); If Echo>1 Then Echo:=0;` then `Printxy(23,14,^S'Yes    ' / ^S'No    ')`. Overlay +33 B |
| BULLETIN (OVL33) | `POSTBUL` (0x0C1C) | `If CurBoard.Echo = 1 Then b.leftby := urec.realname Else b.leftby := unam` (+29 B) |
| MESS2 (OVL36) | `LISTBOARDS`, `SETACTIVE/ConfigEnterArea` | the type column (`'TY'`/`'|T'`) tests `EchoType > 0` instead of `UseNet` (same size, 4 bytes) |

### WFC / exit screen (WAITCALL, OVL02, +267 B in total)

| where | change |
|---|---|
| `exitprog`/`ShowBBS` | new banner: `'ViSiON/2 ',VisVer,' Bulletin Board Software'`, `(C)Ruthless Enterprises 1994`, `Programmed by` / `Crimson Blade & Net Distortion` on separate lines. Support BBS list reordered: Electronic Frontier `(Alph)` comes before Wasted Image, with a blank line after each |
| `NewWFC` | WFC row 12 shows `Strr(Cfg.NodeNum)` instead of `'N/A'` |
| `NEWWFC.INC` (screen typed const, DGROUP) | label `Net Receive Time` → `Node Number     ` (14 bytes in the EXE data segment) |
| `WaitForACall` | the `Win386 : 'Windows 386 v2.xx'` case is removed (MulAware no longer reports it) |

### SUBS2

| where | change |
|---|---|
| `MULTICOLOR` (0x6051), `%%file` escape | `If (M[x]='%') and (Pos('\USERS',UpString(M)) <= 0)`. A `%%` include whose path contains `\USERS` is no longer run as `InputFile`; the `%`+char is printed instead (+38 B). The compiled test is `or ax,ax / jg` (jump if Pos > 0), which `<= 0` reproduces |

### MULAWARE: a newer MulAware revision (+256 B)

vis2orig ships only a precompiled `MULAWARE.TPU` ("MulAware 3.12"). 0.84b links a later
revision. `src/MULAWARE.PAS` is rebuilt from the linked code and matches byte-for-byte. It holds
only what the smart linker kept: `MultiTasker`, `MulVersion`, the detection routines it calls,
and the init block. A source file present at build time takes precedence over the old TPU.

- New `MultiType` order: `None, DESQview, TopView, OS2, WinEnh, DoubleDOS, WinStandard,
  TaskSwitcher, +3 new`. Win386 is gone.
- New detectors, in init order after TaskSwitcher:
  1. int 15h vector − 5 = `'MDOS+'`
  2. int 15h AX=0 → DX=0798h, with a version from int 15h AX=0
  3. DOS major version 30
- OS/2 detection is now "DOS major = 20" instead of "≥ 10". The task-switcher check now also
  requires AX = 0 on return from int 2Fh/4B02h. The DESQview, TopView, DoubleDOS and
  Windows-enhanced checks are re-coded but give the same results.
- The three new enum identifiers aren't recoverable. They are named `MDOSPlus, Int15Mul, OS2v30`
  after what they test.

### Not changed

MAINMENU, GETLOGIN, all other overlays, and all other resident units are identical to vis2orig
once `$A-`/`$B+` are used. Earlier diffs in them were far-call offsets shifted by SUBS2 growing,
or `$B` effects. The precompiled third-party TPUs (PAVT150, PAVTIO, PAVTSND, MNET, SWAPUNIT,
DPMI, …) are unchanged. `GENTYPES.Version` (`'… vo.84 BETA - Sub-Version: A'`) is unchanged.

## Byte-neutral tooling edits (not 0.84b changes)

- `OPENSHAR.PAS`: `unit OpenShare` → `unit OpenShar`, and the matching `uses` lines in
  ANSIEDIT, GETLOGIN, SUBS2, NODESTUF and TOOLS. Real DOS truncated `OPENSHARE.TPU` to
  `OPENSHAR.TPU`; emu2 and exhume's 8.3 staging don't. Unit names aren't in the EXE, so the
  output bytes are identical. Only the map segment name changes (`re/units.toml` id is now
  `OPENSHAR`). No precompiled TPU imports this unit.
- `exhume.toml` `[toolchain] home = "build/toolchain"`, filled by `tools/stage_toolchain.sh`
  with TPC.EXE, TURBO.TPL and the precompiled third-party TPUs. The profile's full-rebuild gate
  doesn't stage `.TPU` files from `src/` by itself.
- `re/symbols.toml` is regenerated from the byte-identical rebuild's `/GD` map by
  `tools/gen_symbols.py`: 620 routines in 80 units, exact sizes, no alignment padding.
  `re/dseg.toml` is regenerated by `tools/gen_dseg.py`: 303 DGROUP publics, with unit and type
  taken from the interface sections where one can be found.
