# VPX Docs (Source Summary)

Summary of the local Visual Pinball X documentation snapshot in [raw/VPX/repo/docs](https://github.com/vpinball/vpinball/tree/master/docs) (39 files in the current mirror at the top level, 78 including `img/` media; refreshed 2026-12-01). Run `update-raw.ps1` to refresh it before re-ingesting.

## Canonical Upstream

- [Visual Pinball X Docs](https://github.com/vpinball/vpinball/tree/master/docs)

## Source Files

Current snapshot file count: 39 top-level files (78 including `img/` media) — `Frontend.md` was added upstream 2026-11-24 and `layoutGuideline.txt` / `vp10_issues.txt` were removed. The table below lists the core files currently referenced by the wiki.

| File                                                                                                                     | Topic                      |
| ------------------------------------------------------------------------------------------------------------------------ | -------------------------- |
| [README.md](https://github.com/vpinball/vpinball/blob/master/docs/README.md)                                                                           | Overview                   |
| [Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md)                                                   | BGFX vs DX9 vs OpenGL      |
| [Script API Reference.md](https://github.com/vpinball/vpinball/blob/master/docs/Script%20API%20Reference.md)                                           | Full scripting API         |
| [View Setup.md](https://github.com/vpinball/vpinball/blob/master/docs/View%20Setup.md)                                                                 | Camera/projection config   |
| [Lights.md](https://github.com/vpinball/vpinball/blob/master/docs/Lights.md)                                                                           | Lighting system            |
| [Stereo.md](https://github.com/vpinball/vpinball/blob/master/docs/Stereo.md)                                                                           | 3D stereo rendering        |
| [VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md)                                                                                     | OpenXR VR spaces, positioning, AR |
| [Latency.md](https://github.com/vpinball/vpinball/blob/master/docs/Latency.md)                                                                         | Latency analysis           |
| [LiveUI.md](https://github.com/vpinball/vpinball/blob/master/docs/LiveUI.md)                                                                           | In-game editor             |
| [Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md)                                                                       | Built-in mini frontend (added upstream 2026-11-24) |
| [Command Line.md](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md)                                                             | CLI options                |
| [FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md)                                                                   | Directory structure        |
| [Plunger Velocity Input User Guide.md](https://github.com/vpinball/vpinball/blob/master/docs/Plunger%20Velocity%20Input%20User%20Guide.md)             | Plunger velocity setup     |
| [Plunger Velocity Input Tech Note.md](https://github.com/vpinball/vpinball/blob/master/docs/Plunger%20Velocity%20Input%20Tech%20Note.md)               | Plunger velocity internals |
| [Accelerometer Velocity Input User Guide.md](https://github.com/vpinball/vpinball/blob/master/docs/Accelerometer%20Velocity%20Input%20User%20Guide.md) | Nudge velocity setup       |
| [Accelerometer Velocity Input Tech Note.md](https://github.com/vpinball/vpinball/blob/master/docs/Accelerometer%20Velocity%20Input%20Tech%20Note.md)   | Nudge velocity internals   |
| [Open Pinball Device User Guide.md](https://github.com/vpinball/vpinball/blob/master/docs/Open%20Pinball%20Device%20User%20Guide.md)                   | OPD support                |
| [Upgrading Table 10.8.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.8.md)                                           | 10.7→10.8 migration        |
| [Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md)                                       | 10.8.1→10.9.0 migration (renamed upstream 2026-11-20) |
| [Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md)                                                                           | Unified iOS/Android/Quest guide |
| [VPZ File Format.md](https://github.com/vpinball/vpinball/blob/master/docs/VPZ%20File%20Format.md)                                                     | Open table-pack format     |
| [Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)                                                                   | 10.8.1 changelog           |
| [Changelog_Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog_Scripts.txt)                                                   | System-script changelog    |
| [Hotkeys.txt](https://github.com/vpinball/vpinball/blob/master/docs/Hotkeys.txt)                                                                       | Keyboard shortcuts         |
| [RegistryKeys.txt](https://github.com/vpinball/vpinball/blob/master/docs/RegistryKeys.txt)                                                             | Ini-only (no-UI) settings  |
| [Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Scripts.txt)                                                                       | Script notes               |
| [CommandReference.txt](https://github.com/vpinball/vpinball/blob/master/docs/CommandReference.txt)                                                     | Internal command reference |

## Key Takeaways

- VPX is cross-platform (Win/Mac/Linux/iOS/Android) with BGFX as the current build
- Multithreaded engine in BGFX decouples rendering from physics for low latency
- Rich VBScript API covering all table elements, physics, audio, and rendering
- Two view modes: Perspective Camera (desktop) and Window Projection (pincab)
- Physical lighting model with incandescent simulation (filament temperature)
- Velocity-based input (plunger + accelerometer) is strongly recommended over position/acceleration
- Open Pinball Device is the emerging standard for cabinet controllers
- SharedMemory API enables external apps (DMD, backglass, tools) to interface with VPX
- Comprehensive upgrade guides for 10.8 and 10.9.0 (input system rewrite)
- Since 10.9.0, VPX with no command line starts its own built-in mini frontend (table wheel, media, themes) — see [VPX Frontend](../concepts/VPX%20Frontend.md)

## Late-2026 Changes (re-ingested 2026-11-04, 2026-11-06, 2026-11-14, 2026-11-21, 2026-11-30, 2026-12-01)

Upstream docs moved substantially since the April 2026 ingest ([Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [Changelog_Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog_Scripts.txt)):

- **VPZ table pack format** — open zip/folder pack of JSON + scene assets, an editable alternative to the binary `.vpx` OLE container; preliminary, not production-ready ([raw/VPX/repo/docs/VPZ File Format.md](https://github.com/vpinball/vpinball/blob/master/docs/VPZ%20File%20Format.md)); core tables converted to VPZ packs
- **ScoreView plugin renamed to Nixie**; per-table layout files are now `.nix` with target-display sections ([raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md))
- **B2S plugin enabled by default as the backglass renderer**; the included-plugin list names it 'B2S — a newer B2S renderer which supports light fading, better mech animation' ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)); the 10.8.1-era `[Plugin.B2SLegacy]` ini key (dekay) is not in the 10.9 plugin set ([raw/ExternalWikis/dekay-vpinball-wiki/repo/AddressableLED.md](https://github.com/dekay/vpinball-wiki/wiki/AddressableLED))
- **Opus audio**: `.opus` (Ogg Opus, libopusfile) supported for table sounds and music
- **Hardcoded VPinMAME keys removed from system scripts**: F4 (lock display), F5 (double size), F6 (dips), F12 (volume) become in-game UI table options (VPinMAME COM controller only)
- **New system scripts 3.62**: `spike1.vbs` (Stern Spike 1), `tecnoplay.vbs`, `wpc_ph.vbs`, `p2k.vbs`, `pinheck.vbs`, `playbar.vbs`; core.vbs `cvpmTimer` queue/ownership fixes
- **Mobile guide unified** into [Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md) (iOS 26+ App Store, Android 13+ Google Play/APK, Meta Quest sideload); Wasm builds supported
- Flasher `VideoCap` API deprecated (reported by the table audit)
- **VR doc added upstream 2026-11-06**: [VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md) documents the OpenXR scene as 4 nested space references (Room / Cabinet feet / Cabinet / Playfield — only Playfield carries physics), the room-positioning + lockbar-dimension parameter model with the full `PlayerVR.*` settings reference, in-play view nudge / Align-VR-view / controller recentering, seated tilt, and colorkeyed passthrough **augmented reality** (10.8.1 Beta) → filed in [VPX VR Setup](../concepts/VPX%20VR%20Setup.md)
- **Per-table Physics Profile 10.9 documented in the Changelog (upstream 2026-11-13/14)**: a per-table 'Physics Profile' option in the table's physics properties (default 10.8; new tables use 10.9) opts into the corrected physics engine behavior — including a rewritten **gate** model (the collider is a trigger zone tracking the actual moving wire/plate between its angle limits, stopping the ball only when the wire cannot follow) and exact **sloped quad ramp side walls** (replacing subdivided rectangles whose dead zones let balls escape on steep sections) → filed in [Visual Pinball X](../projects/Visual%20Pinball%20X.md) ([Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Dev stream renumbered 10.8.1 → 10.9.0 (upstream 2026-11-20)**: [Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt) is now "VP 10.9.0 Changelog"; [Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md) dates the BGFX build as "introduced with version 10.9.0"; "Upgrading Table 10.8.1.md" renamed to [Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md); doc footers read "10.9.0 Beta" (top-level file count unchanged at 40)
- **VR.md space-reference model revised (upstream 2026-11-20)**: the 4 nested space references (Room / Cabinet feet / Cabinet / Playfield) collapse to **2** (Room + Playfield, the cabinet riding inside the playfield space); `PlayerVR.LockFeetToGround` removed from the settings reference (feet-unlock option, controller-measured lockbar width); desktop-window-during-VR display options (black / full scene / playfield only / one eye mirrored); OpenXR backends on Linux → re-filed in [VPX VR Setup](../concepts/VPX%20VR%20Setup.md) ([VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md))
- **Mini frontend documented (new doc `Frontend.md`, upstream 2026-11-24, expanded 2026-11-28/29)**: VPX now starts into a built-in table-wheel frontend when no command is given — catalog scan cache, media (image/APNG/video) slots, in-game-UI chrome with table actions, filtering/sorting, jukebox attract mode, cabinet/desktop/FSS/XR presentations, and color-keyed theme images → filed in [VPX Frontend](../concepts/VPX%20Frontend.md) ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md))
- **Command line reworked (upstream 2026-11-28/29)**: `-Edit` is cross-platform (Win32 editor on Windows editor builds, live editor elsewhere, filename optional), new `-WinEdit`, `-GLES` removed, `-Minimized`/`-ExtMinimized` deprecated (with `-Play`, `-Minimized` disables the pause menu so ESC exits), `-RegServer`/`-UnregServer` marked Windows-editor-build-only ([raw/VPX/repo/docs/Command Line.md](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md), [raw/VPX/repo/docs/CommandLineParameters.txt](https://github.com/vpinball/vpinball/blob/master/docs/CommandLineParameters.txt))
- **In-game hotkeys documented as remappable (upstream 2026-11-24)**: `Hotkeys.txt` now lists the default in-play bindings as remappable in the in-game menu — F12 menu, ESC exit, P pause, F11 performance overlay (macOS F1), F10 stereo-mode select, `-`/`=` volume, keypad 5 Align VR view, D debugger, O debug balls, Left Alt+1 tournament file, and mirror-table by holding both flipper buttons at table start ([raw/VPX/repo/docs/Hotkeys.txt](https://github.com/vpinball/vpinball/blob/master/docs/Hotkeys.txt))
- **`RegistryKeys.txt` rewritten as an ini-only-settings list (upstream 2026-11-26)**: the registry-era wording is gone — the file now documents settings read from `VPinballX.ini`/table `.ini` that have **no UI exposure** (`PhysicsMaxLoops`, `Autostart`, `AutostartRetry`, `asenable`, `Mirror`, `MinPhysLoopTime`); `Exitconfirm`, `Volmod`, `PlungerFilter`, `PlungerNormalize` were dropped from the list, and `MinPhysLoopTime` is scoped to DirectX 9/OpenGL builds ([raw/VPX/repo/docs/RegistryKeys.txt](https://github.com/vpinball/vpinball/blob/master/docs/RegistryKeys.txt))
- **Documentation refresh wave (upstream 2026-11-24/27)**: nudge/plunger/OPD guides rewritten around the 10.9 in-game sensor dialogs, view-setup and stereo pages re-scoped to the in-game UI, live-editor shortcut list expanded, latency page notes automatic ball-latency prediction, mobile touch-zone map restructured, build-flavor page restructured (OpenGL/OpenVR status, standalone player on Windows) → filed in [VPX Accelerometer Input](../concepts/VPX%20Accelerometer%20Input.md), [VPX View Setup](../concepts/VPX%20View%20Setup.md), [VPX Stereo 3D](../concepts/VPX%20Stereo%203D.md), [VPX Latency](../concepts/VPX%20Latency.md), [VPX Standalone](../concepts/VPX%20Standalone.md), [Visual Pinball X](../projects/Visual%20Pinball%20X.md)
- **Frontend audio media + docs/index wave (upstream 2026-11-29, commit `42ab922`)**: `Frontend.md` gains the `(Audio)` / `(AudioLaunch)` slots — audio files (`.mp3`/`.ogg`/`.opus`/`.wav`/`.flac`) played on the backglass sound device at the backglass volume scaled by `Frontend.TableAudioVolume`, with `Frontend.TableAudio` looping the selected table's `(Audio)` while browsing and `Frontend.LaunchAudio` firing `(AudioLaunch)` on launch; `Frontend.SetupDone` is now set when the startup wizard is finished **or dismissed with 'Don't ask again'** → filed in [VPX Frontend](../concepts/VPX%20Frontend.md) ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md)). Same commit: `Changelog.txt` gains the **InGameUI startup wizard**, the **pure-editor Win32 editor** (legacy 'Select Table on Start/on Player Close' and 'Load on Start' removed), the FSAA bicubic downsampling now used **in VR in place of the VR resolution factor**, and the expanded frontend bullet (media list/delete, filter/sort, jukebox mode, APNG/WebM-alpha media); `docs/README.md` adds the **Frontend** entry to the documentation index; the project README is re-scoped (bgfx renderer targets incl. DX12/WebGPU with DX9/GL deprecated, built-in frontend, multithreaded engine with VRR, WebAssembly browser builds, experimental Windows arm64, 1100+/700+/3500+ table counts) → [Visual Pinball X](../projects/Visual%20Pinball%20X.md), [VPX VR Setup](../concepts/VPX%20VR%20Setup.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [raw/VPX/repo/docs/README.md](https://github.com/vpinball/vpinball/blob/master/docs/README.md))
- **Changelog feature wave (upstream 2026-11-20)**: 'Audit & Fix' table optimizer (WebP/EXR/Opus re-encode), texture compression enabled by default with per-table GPU-format disk cache, analytically raytraced balls + motion blur, AgX tonemapper matched to Blender/Godot, Nuance/Lottes CRT filtering + LCD profile, FAAA AA, MSAA in the multithreaded renderer, haptic audio output for tactile transducers, VPinMAME DIP/volume into InGameUI, LiveEditor tool additions (reference images, point edit, measure, script-editor IDE features), cross-instance clipboard, gate/spinner ball-contact physics refinements → filed in [Visual Pinball X](../projects/Visual%20Pinball%20X.md) ([Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))

## Wiki Pages Generated

- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — Project page
- [VPX Scripting](../concepts/VPX%20Scripting.md) — Concept page
- [VPX Frontend](../concepts/VPX%20Frontend.md) — Concept page
- [VPX View Setup](../concepts/VPX%20View%20Setup.md) — Concept page
- [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md) — Concept page
- [VPX Stereo 3D](../concepts/VPX%20Stereo%203D.md) — Concept page
- [VPX Latency](../concepts/VPX%20Latency.md) — Concept page
- [VPX Plunger Input](../concepts/VPX%20Plunger%20Input.md) — Concept page
- [VPX Accelerometer Input](../concepts/VPX%20Accelerometer%20Input.md) — Concept page
- [Open Pinball Device](../concepts/Open%20Pinball%20Device.md) — Concept page


