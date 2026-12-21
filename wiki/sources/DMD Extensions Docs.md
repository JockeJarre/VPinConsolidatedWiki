# DMD Extensions Docs

Summary of 6 DMD Extensions documentation files from the local snapshot in [raw/DMD-Extensions/repo](https://github.com/freezy/dmd-extensions) (refreshed 2026-12-21). Run `update-raw.ps1` to refresh it before re-ingesting.

## Canonical Upstream

- [DMD Extensions](https://github.com/freezy/dmd-extensions)

## Source Files

| File | Contents |
|------|----------|
| [README.md](https://github.com/freezy/dmd-extensions/blob/master/README.md) | Overview, supported games/displays, features, install, configuration |
| [LibDmd/README.md](https://github.com/freezy/dmd-extensions/blob/master/LibDmd/README.md) | RenderGraph architecture, frame formats, routing, colorization |
| [PinMameDevice/README.md](https://github.com/freezy/dmd-extensions/blob/master/PinMameDevice/README.md) | `DmdDevice.dll` C API header and history |
| [PinMameDevice/PinballFX_IDs.md](https://github.com/freezy/dmd-extensions/blob/master/PinMameDevice/PinballFX_IDs.md) | Numeric game IDs for per-game `DmdDevice.ini` overrides in Pinball FX |
| [Console/Server/README.md](https://github.com/freezy/dmd-extensions/blob/master/Console/Server/README.md) | Network streaming via WebSocket (server + client modes) |
| [ProPinballBridge/README.md](https://github.com/freezy/dmd-extensions/blob/master/ProPinballBridge/README.md) | Boost message-queue IPC bridge for Pro Pinball Timeshock |

## Key Facts

- Ships as `DmdDevice.dll` (32-bit) and `DmdDevice64.dll` (64-bit); the standard DMD output library used by VPM and FlexDMD
- Core library (`LibDmd`) routes frames via a typed `RenderGraph`: source → optional converter → one or more destinations
- Six frame formats: 2-bit gray, 4-bit gray, 2-bit colored, 4-bit colored, RGB24, Bitmap
- Supports all common real DMD hardware: PinDMD v1/v2/v3, PIN2DMD, Pixelcade, ZeDMD
- Virtual DMD output with pixel-shader dot rendering for monitor setups
- Frame colorization via Serum (`.cROMc`, libserum 3.0.0 since 2026-12-12 — old `.cRZ`/`.cROM`/v1 files are no longer loaded) or VNI/PAL/PAC formats
- Network streaming over WebSocket (dmdext `server` and `network` destination modes)
- Per-game configuration in `DmdDevice.ini`; Pinball FX supports numeric game ID sections

## Late-2026 Changes (re-ingested 2026-11-04, 2026-12-13, 2026-12-21)

- **v3.0.0 release + Core packages aligned with libzedmd 0.12.0 (upstream 2026-12-20, commits `ee10a3e`/`5b74448`/`e839cea`, 3 commits since `c4fc35d`; docs delta: build-nuget/README.md)**: the NuGet default `ZEDMD_VERSION` moves **0.11.0 → 0.12.0** ([raw/DMD-Extensions/repo/build-nuget/README.md](https://github.com/freezy/dmd-extensions/blob/master/build-nuget/README.md), with `fetch-natives.sh`/`pack.ps1`/the core-NuGet workflow following), aligning the `LibDmd.Core` packages with the libzedmd 0.12.0 binaries already bundled since 2026-12-12 — the previous bullet's "`build-nuget/README.md` still pins `ZEDMD_VERSION=0.11.0`" observation is superseded; `VersionAssemblyInfo.cs` moves 2.5.1-SNAPSHOT → **3.0.0** and the **v3.0.0 release is tagged** (`e839cea` "release: v3.0.0"); the `LibDmd.Core.Native.win-x64` payload now lets the ZeDMD archive provide its own dependencies (bundled `sockpp64.dll` dropped; `libserialport64-0.dll` also ships renamed as `libserialport.dll`); the Windows draft-release script learns to preserve the release tag against GitHub's untagged-draft names (CI only) — source-page note only; no end-user feature change in the fetched docs
- **Serum section rewritten for libserum 3.0.0 (upstream 2026-12-12, commits `7c37a42`/`dc86408`/`f8a8e90`)**: the bundled [libserum](https://github.com/PPUC/libserum/releases) moves 2.8.2 → **3.0.0** (the README's library link also moves from zesinger/libserum to **PPUC/libserum**) and loads **only `.cROMc`** files — `.cRZ`, `.cROM` and Serum v1 colorizations are not loaded, renaming an older file does not convert it, and a compatible `.cROMc` must come from the colorization's author; Serum v2 colorizations are **named after the game folder** (e.g. `cp_16/cp_16.cROMc` — the Champion Pub example tree is rewritten accordingly); **scenes and scaling settings are now part of the colorization**; loading an **unsigned file in the new 3.0 format adds a 30-second delay** (compatible 2.8.2-era files are unaffected); a successfully loaded Serum colorization takes priority over VNI/PAL/PAC files in the same folder; the manual DLL override now points at matching `serum.dll` (32-bit) / `serum64.dll` (64-bit) from the libserum releases ([raw/DMD-Extensions/repo/README.md](https://github.com/freezy/dmd-extensions/blob/master/README.md)) → filed in [DMD Extensions](../projects/DMD%20Extensions.md), [Altcolor](../concepts/Altcolor.md). The same wave: `LibDmd.Core/PACKAGE.md` says `.cROMc`, the NuGet default `SERUM_VERSION` moves 2.8.2 → 3.0.0 ([raw/DMD-Extensions/repo/build-nuget/README.md](https://github.com/freezy/dmd-extensions/blob/master/build-nuget/README.md)), and the bundled `zedmd64.dll`/`zedmd.dll` binaries are updated to **libzedmd 0.12.0** (binary-only commits `dc86408`/`7c37a42`, no doc delta; `build-nuget/README.md` still pins `ZEDMD_VERSION=0.11.0`)

## Earlier Late-2026 Changes (re-ingested 2026-11-04)

- **Bundled libserum updated to v2.8.2** (Nov 2026): the embedded x64/x86 `serum.dll` binaries replace 2.6.0 and the NuGet native package default moves 2.5.2 → 2.8.2; frame struct and return flags unchanged, 2.8.2 only adds functions ([commit 9387c66](https://github.com/freezy/dmd-extensions/commit/9387c66046a1390cd81170c4defe3710f59ec8cd)); the README's libserum troubleshooting section (manual DLL drop-in alongside `DmdDevice.dll`) is unchanged ([raw/DMD-Extensions/repo/README.md](https://github.com/freezy/dmd-extensions/blob/master/README.md))
- **`PinMameDevice/DmdDevice.ini` and the Pinball FX numeric game-ID list refreshed** (Jun 2026), alongside flipper-strength-related solenoid behavior changes on the VPM side ([raw/DMD-Extensions/repo/PinMameDevice/PinballFX_IDs.md](https://github.com/freezy/dmd-extensions/blob/master/PinMameDevice/PinballFX_IDs.md))
- **LibDmd.Core NuGet packaging expanded (upstream 2026-11-12)**: a new `LibDmd.Core.Unity` package ships the Windows and SDL display backends plus a Unity-compatible `System.IO.Ports.dll` shim under `unity/managed/` (restore alongside `LibDmd.Core` at the same version); the `LibDmd.Core.Native.win-x64` payload now includes Serum, ZeDMD, USB and Windows support DLLs including `libserialport.dll`; `core-v*` tag publishes go through **NuGet Trusted Publishing** (no API key) ([raw/DMD-Extensions/repo/build-nuget/README.md](https://github.com/freezy/dmd-extensions/blob/master/build-nuget/README.md)) — developer-facing packaging, no end-user feature change
- Heavy upstream engineering activity (cross-platform `LibDmd.Core` work, FSQ animation-format decoding, macOS/Linux native packaging) lives mostly **outside the fetched documentation folders** — no documented feature changes to file beyond the above; monitor upstream before citing these as features

## See Also

- [DMD Extensions](../projects/DMD%20Extensions.md)
- [DMD](../concepts/DMD.md)
- [FlexDMD Docs](FlexDMD%20Docs.md)


