@echo off
rem Build ViSiON/2 v0.84 Beta B (VISION.EXE + VISION.OVR)
rem Requires: Borland Turbo Pascal 6.0 (1990) (TPC.EXE + TURBO.TPL on PATH, or set TPC=path\to\TPC.EXE)
set OUTDIR=%1
if .%OUTDIR%==. set OUTDIR=BUILD
set COMP=%TPC%
if .%COMP%==. set COMP=TPC
if not exist %OUTDIR%\NUL mkdir %OUTDIR%
%COMP% /B /GS /GP /L /$A- /$F+ /$O+ /$V- /$R- /$S- /$I- /$B+ /E%OUTDIR% /U%OUTDIR%;SRC /ISRC /OSRC SRC\VISION.PAS
if errorlevel 1 goto fail
echo.
echo Build succeeded: %OUTDIR%\VISION.EXE and %OUTDIR%\VISION.OVR
goto done
:fail
echo.
echo Build FAILED. Ensure Borland Turbo Pascal 6.0 (1990) TPC.EXE is on PATH or set TPC=path\to\TPC.EXE
:done
set OUTDIR=
set COMP=
