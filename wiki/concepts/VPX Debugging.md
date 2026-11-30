# VPX Debugging

Debugging workflow for [Visual Pinball X](../projects/Visual%20Pinball%20X.md) regressions and crashes: first-line troubleshooting, bisecting builds, capturing logs and stack traces, frame-capturing rendering issues, and filing a useful bug report.

> Source: community wiki (secondary); fully additive — the primary docs have no debugging page.

## First-Line Troubleshooting

- **Start with `vpinball.log`** — the runtime log is the first stop for any diagnosis; see [VPX File Layout](VPX%20File%20Layout.md) for its location. **DOF** writes its own `DirectOutput.log`, inside the `directoutputconfig` folder of the configuration directory ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md](https://github.com/dekay/vpinball-wiki/wiki/Troubleshooting,-Table-Fixes-&-Performance-Optimizations), §Troubleshooting, expanded upstream 2026-11-25)
- **Delete `VPinballX.ini` after backing it up** when a strange problem shows up that nobody else reports — a missing, stale, or bad value can creep in and cause weird behavior
- The usual PC steps apply: reboot after an OS/driver update, and **exclude the VPinball-related directories from antivirus scanning**

## Bisecting Regressions

Use `git bisect` on the vpinball repository between a known-good and known-bad build: check out midpoints, build each candidate, test one table, and mark good/bad until the regressing commit is isolated ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Debugging.md](https://github.com/dekay/vpinball-wiki/wiki/Debugging), §git bisect).

## Debug Builds and Logs

- Run **debug builds with symbols** to capture stack traces from crashes; symbolize crash dumps against the matching build
- Consult the **stdout/debug log** — VPX-Debug builds write a debug log; on Windows, when no GUI console is attached, capture with a DebugView/OutputDebugView-style tool
- **Windows Event Log** and crash dialogs identify the faulting module
- The runtime log file is `vpinball.log` in the configuration directory — see [VPX File Layout](VPX%20File%20Layout.md)

## Render Frame Capture

Capture a single VPX frame with **Renderdoc** to inspect draw calls, textures, and shader passes — the way to localize rendering regressions to a specific pass ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Debugging.md](https://github.com/dekay/vpinball-wiki/wiki/Debugging), §Renderdoc).

## Crash Reporting Protocol

A useful VPX bug report includes ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Debugging.md](https://github.com/dekay/vpinball-wiki/wiki/Debugging), §Crash reporting):

1. VPX build/version (release number or Actions revision)
2. GPU model and driver version
3. The `VPinballX.ini` (or the relevant keys)
4. The table: `.vpx` file and its version
5. Exact reproduction steps
6. The log file and/or crash dump

Mobile platforms: iOS support goes through email/Discord (`#vpx-standalone-mobile`), **not** GitHub issues; script errors on mobile are usually Wine VBScript quirks — see [VPX Standalone](VPX%20Standalone.md).

## Table-Level Repair

- **NVRAM reset**: "high scores gone / mechanism stuck at boot" → delete the table's NVRAM files (`keyram`/`backupram`, per the Glossary definitions: keyram = battery-backed game settings, backupram = high scores) to force clean re-initialization ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md](https://github.com/dekay/vpinball-wiki/wiki/Troubleshooting,-Table-Fixes-&-Performance-Optimizations), §NVRAM fix)
- **Custom fonts**: tables referencing fonts load them from the OS font directory (not embedded) — missing fonts break the display; install the font (matters on Linux/Wine). Check `vpinball.log` for font messages: a missing **DMD** font falls back to Liberation Sans Regular, a missing **PUP** font can leave no text at all. Fix a DMD font by installing it **alongside the `.vpx`** (e.g. the common `Digital-7Italic-Italic.ttf`); PUP fonts generally go in a `fonts/` subfolder of `pupvideos/` in the 10.8.1+ layout ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md](https://github.com/dekay/vpinball-wiki/wiki/Troubleshooting,-Table-Fixes-&-Performance-Optimizations), §Missing or Incorrect Fonts)
- **A few tables won't accept coins** (some early Bally/Gottlieb systems): they need a **preinitialized `.nv` file** in the table's `nvram` folder — otherwise they look fine but reject coins ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md](https://github.com/dekay/vpinball-wiki/wiki/Troubleshooting,-Table-Fixes-&-Performance-Optimizations), §A Few Tables Won't Accept Coins; see [VPX VR Setup](VPX%20VR%20Setup.md) for the Bally/Gottlieb NVRAM pack)
- Sidecar `.vbs` overrides and `vpxtool` script extraction/repair — see [VPX File Layout](VPX%20File%20Layout.md) and the community patch repo jsm174/vpx-standalone-scripts
- Performance tuning levers (texture scaling/compression, PreRenderLimit, disable reflections/SSAO, lower FSAA) sit on the same ini surface as [VPX Latency](VPX%20Latency.md) settings
- **`.vpx` file-size optimization** with [`vpxtool optimize`](../projects/Vpxtool.md) (drops unused embedded fonts, converts media to compact formats): `--mono --flac` compresses playfield sounds to mono FLAC — safe because VPX 10.8.1+ converts stereo playfield sources to mono internally and re-mixes them itself; backglass stereo audio is always preserved. `--max-image-size=768` resizes oversized images/textures for VRAM-limited devices; helps offset texture-cache storage growth ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md](https://github.com/dekay/vpinball-wiki/wiki/Troubleshooting,-Table-Fixes-&-Performance-Optimizations), §.vpx File Size Optimizations; `--mono` flag usage corrected upstream 2026-11-03)
- **Audio gain per source (LiveUI)**: the gain of each audio source generated by VPX is adjustable from the `Audio Settings` page of the **F12 LiveUI** (section still marked TODO upstream) ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Sound.md](https://github.com/dekay/vpinball-wiki/wiki/Sound), §Volume Adjustment via the LiveUI, upstream 2026-11-12); per-table **PinMAME service-menu volume** emulation is covered alongside it (§Volume Adjustment via PinMAME)
- **Silent PinMAME tables = incomplete split-set ROMs**: clone ROM zips in a table's `pinmame/roms` folder may contain only the code file and lack the sampled-audio files (e.g. `.l1`), because PinMAME split sets keep the sound in the parent ROM. Fixes: drop the parent ROM zip alongside the clone, copy the audio files into the clone zip (a "non-merged" set), or — not recommended — rely on PinMAME's global `roms` dir fallback (the fallback may be removed, and the wasm/browser backend requires the table folder to be self-contained). Diagnose via `vpinball.log`: repeated `... NOT FOUND` lines ending in `SOUND WAS DISABLED DUE TO PROBLEMS WITH SOUND ROMS` ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Sound.md](https://github.com/dekay/vpinball-wiki/wiki/Sound), §Missing Sound in Some Tables, upstream 2026-11-06)

## See Also

- [VPX File Layout](VPX%20File%20Layout.md) — log and ini locations
- [VPX Latency](VPX%20Latency.md) — rendering/latency settings to isolate
- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — the in-game menu (`F12`) also hosts the script debugger (`D`) and debug-balls (`O`) actions, remappable in play ([raw/VPX/repo/docs/Hotkeys.txt](https://github.com/vpinball/vpinball/blob/master/docs/Hotkeys.txt))
- [VPX Standalone](VPX%20Standalone.md) — mobile support channels, script quirks
- [Unofficial Visual Pinball Wiki](../sources/Unofficial%20Visual%20Pinball%20Wiki.md) — source collection (secondary)
