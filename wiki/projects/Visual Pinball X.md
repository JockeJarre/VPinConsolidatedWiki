# Visual Pinball X

Visual Pinball X (VPX) is a feature-rich pinball table simulator and editor for Windows and other platforms. It serves as both an all-in-one editor and player for creating and playing virtual pinball tables with physics simulation, supporting desktop play, VR/AR, [VPX Stereo 3D](../concepts/VPX%20Stereo%203D.md), and physical [pincab setups](../concepts/Pincab%20Setup.md).

## Overview

VPX is the core of the virtual pinball ecosystem. Tables are authored in the VPX editor using VBScript for game logic, then played in the VPX player which handles physics, rendering, and input. VPX integrates with [B2S Backglass Server](B2S%20Backglass%20Server.md) for [backglass](../concepts/Backglass.md) display, PinMAME for ROM emulation, and the [DirectOutput Framework](DirectOutput%20Framework.md) for physical feedback.

## Version Lines: 10.8 vs 10.9

10.9 is a full engine overhaul (BGFX renderer, rebuilt physics, OpenXR-only VR, built-in frontend, in-game sensor UI), renumbered from the 10.8.1 dev stream on 2026-11-20. The consolidated per-version breakdown lives on [VPX 10.9 Overhaul](../concepts/VPX%2010.9%20Overhaul.md); version-specific details are marked 10.8/10.9 on the concept pages.

## Build Flavors

### BGFX (Current — 10.9.0+)
- Most modern and feature-complete variant
- Supports Vulkan, Metal, DirectX 11/12, OpenGL/ES, WebGPU (the upstream feature list names these as the bgfx targets, with the legacy DirectX 9 and OpenGL builds marked working-but-deprecated)
- VR/AR via OpenXR, HDR display support
- Real [stereo rendering](../concepts/VPX%20Stereo%203D.md)
- **Multithreaded engine** decoupling rendering from gameplay for low [latency](../concepts/VPX%20Latency.md)
- Additional output windows ([DMD](../concepts/DMD.md), score displays)
- CPU requirement: x86/x64 BGFX builds (Windows, Linux, macOS) need an **SSE4.2-capable CPU** (Intel Core i 1st gen./Nehalem, AMD Bulldozer/Jaguar or newer); the DX9 and OpenGL builds stay on SSE2 (changelog feature list, upstream 2026-12-14)
- Cross-platform: Windows (x64/x86, experimental arm64), Linux (x64/arm, incl. Raspberry Pi and RK3588), macOS, iOS/iPadOS, Android, Meta Quest, and web browsers (WebAssembly)

### DirectX 9 (Deprecated)
- Original VPX flavor developed over 20+ years
- Reference build for backward compatibility; no longer recommended
- ⚠️ CONFLICT (secondary source): DX9 called "the go-to version for most users"
  ([raw/ExternalWikis/dekay-vpinball-wiki/repo/About-Visual-Pinball.md](https://github.com/dekay/vpinball-wiki/wiki/About-Visual-Pinball) — Primary: DX9 is deprecated, BGFX is the recommended build ([raw/VPX docs](https://github.com/vpinball/vpinball/tree/master/docs))

### OpenGL (Deprecated)
- Initial VR headset support; superseded by BGFX

### Cross-Platform Builds — Standalone
The BGFX engine runs on all platforms, but the other-OS builds ship **without the table editor and preferences GUI** — the community calls them **VPX Standalone**; see [VPX Standalone](../concepts/VPX%20Standalone.md).

- ⚠️ CONFLICT (secondary source): "VPX is supported only on Windows, while VPX Standalone runs on other operating systems"
  ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Home.md](https://github.com/dekay/vpinball-wiki/wiki) — Primary: VPX (BGFX) is cross-platform ([raw/VPX docs](https://github.com/vpinball/vpinball/tree/master/docs)). Reconciliation: full editor VPX = Windows; cross-platform builds are the editor-less Standalone derivative

**Bitness**: Tables work on both 32-bit and 64-bit builds. x64 builds offer better multithreading and memory.

**Download artifact names** (upstream 2026-12-13): the cross-platform flavor is the default distribution and packages use unqualified names `VPinballX-<version>-<platform>-...` (Windows player, macOS, Linux, mobile, single-board-computer, web); packages for the legacy Windows editor/application explicitly include a 'Legacy' marker and the renderer name — `VPinballX-Legacy_BGFX-...`, `VPinballX-Legacy_GL-...`, `VPinballX-Legacy_DX9-...` — are Windows only, keep the legacy editor, and use the deprecated Microsoft VBScript interpreter instead of the new one ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md)) → choosing one is covered on [VPX 10.8 to 10.9 Migration](../concepts/VPX%2010.8%20to%2010.9%20Migration.md)

## File Layout

See [VPX File Layout](../concepts/VPX%20File%20Layout.md) for the full cross-platform layout, search priority, and per-OS configuration paths. Summary:

### Installation Structure (Windows)
- **Application**: `C:\Program Files\...`
- **Settings**: `C:\Users\xxx\AppData\Roaming\...` (per-minor-version subfolder in 10.8.1+)
- **Tables**: User-configured folder

### Recommended Table Folder Organization
```
Table Name (Manufacturer Year)/
├── Table file v1.1.vpx              ← Main VPX file
├── Table file v1.1.ini              ← Table setting overrides
├── Table Name.directb2s             ← Backglass
├── Table Name (Manufacturer Year).info  ← Metadata (JSON)
├── altsound/                        ← AltSound plugin files
├── autosave/                        ← Windows editor autosaves
├── cache/                           ← Auto-generated cache, one subfolder per table file
├── music/                           ← For PlayMusic command
├── pinmame/roms/ pinmame/nvram/     ← PinMAME data
├── pupvideos/                       ← PinUp Player content
├── scripts/                         ← Additional scripts
├── user/                            ← VPReg.ini (saved values; legacy VPReg.stg still read)
└── medias/                          ← Frontend media files
```

### File Search Priority
1. Along table file with table filename
2. Along table file with containing folder name
3. Custom legacy folder (component-specific)

### Settings
- **Global**: `VPinballX.ini` (user-adjustable via in-game UI)
- **Table overrides**: Named after table file or containing folder
- Custom settings file via `-Ini` command line option
- Settings moved from the Windows Registry to ini files; the registry-era layout (global `VPinMAME\roms\`, Baller-managed trees) survives in community FAQ/Windows pages as **legacy VP9-era advice** — see [VPX File Layout](../concepts/VPX%20File%20Layout.md)
- The community **Baller Installer** bundles stable pinned releases (e.g. 10.8.0) and does not follow development builds like 10.8.1 — check the installed version before applying 10.8.1-era guidance ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Windows-Baller-Installer.md](https://github.com/dekay/vpinball-wiki/wiki/Windows-Baller-Installer))
  - ⚠️ CONFLICT (secondary source): registry-key settings storage, `regsvr32` repair steps, global ROM folders
    ([raw/ExternalWikis/dekay-vpinball-wiki/repo/FAQ.md](https://github.com/dekay/vpinball-wiki/wiki/FAQ), Windows.md) — Primary: ini model with per-table config ([raw/VPX docs](https://github.com/vpinball/vpinball/tree/master/docs))

## Command Line Options

With **no command line at all**, VPX starts in the built-in frontend — see [VPX Frontend](../concepts/VPX%20Frontend.md).

```
VPinballX.exe [options]
  -Play [file]           Load and play table
  -Edit [opt file]       Table editor: Win32 editor on Windows editor builds, live editor elsewhere
                         (loading failure starts the editor as if no file was given)
  -WinEdit [opt file]    Win32 editor (Windows editor build only)
  -LiveEdit [opt file]   Live editor
  -PovEdit [file]        Live-editing mode, export new POV on exit
  -Pov [file]            Export POV and close
  -Audit [file]          Audit the table
  -ExtractVBS [file]     Export the table script and close
  -Convert [src] [dst]   Convert between .vpx and VPZ pack formats (folder target = folder pack)
  -TournamentFile [table] [tournament]  Convert a tournament file to .png
  -Ini [file]            Use custom settings file
  -TableIni [file]       Use custom table settings file (needs a command with a table filename)
  -PrefPath [path]       Custom preferences path
  -LessCPUthreads        Limit parallel execution
  -CaptureAttract [n] [fps] [file] [noloop]  Capture attract frames (legacy QOI-sequence form)
  -CaptureAttract [spec.json]  Capture attract medias per a JSON capture specification (frontend media capture's engine)
  -v                     Print version and quit
  -c1..c9 [param]        Custom params (GetCustomParam)
  -Minimized             Deprecated; with -Play it disables the debugger
  -ExtMinimized          Deprecated, silently ignored
```

`-RegServer` / `-UnregServer` are Windows-editor-build-only; the legacy `-GLES` emission-scale override has been **removed** ([raw/VPX/repo/docs/Command Line.md](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md), reworked upstream 2026-11-28/29)

`-CaptureAttract spec.json` runs a **JSON capture specification** (comments allowed; relative paths relative to the spec file) — this is what the frontend media capture uses ([raw/VPX/repo/docs/Command Line.md](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md) §Capture specification, upstream 2026-12-07): `version` (must be 1), `table`, `mode` (`video` default / `still`), `startupWaitSeconds` (0–300, default 30 of simulated attract mode), `playfieldViewMode` (`system` (system play mode, default — upstream 2026-12-22 revision, was `default` = table default)/`desktop`/`cabinet`/`fullSingleScreen`), `hide` (hidden output windows), `skipEmptyAncillaryDisplays`, `progressEvents` (`VPXCAPTURE {json}` progress/done/error lines on stdout), `workDir`, `video.{fps (1–120, default 30), maxFrames (1–36000, default 900), trimToLoop (cut at the first attract loop, default true), output (`f4v` H.264 or `qoi-sequence`), crf (0–51, default 20), preset (ultrafast–veryslow, default medium)}`, and a `displays` array (each display at most once): `id` (`playfield`, `backglass`, `scoreview`, `topper`), optional `width`/`height` (both or none, 0 = output size) and output `file` (`.webp` stills / `.f4v` videos) or `sequencePrefix` (QOI sequence); unlisted displays are disabled. The **legacy form** captures the playfield — and the backglass when shown — as QOI image sequences into a 'Capture' folder next to the table. See [VPX Frontend](../concepts/VPX%20Frontend.md) §Media capture

## Scripting

VPX uses VBScript for table logic. See [VPX Scripting](../concepts/VPX%20Scripting.md) for the full API reference.

### Key Global Variables
| Category | Examples |
|----------|----------|
| **Time** | `GameTime`, `PreciseGameTime`, `SystemTime`, `FrameIndex` |
| **Input** | `LeftFlipperKey`, `RightFlipperKey`, `PlungerKey` |
| **Rendering** | `RenderingMode` (0=2D, 1=Stereo, 2=VR), `WindowWidth/Height` |
| **Audio** | `PlaySound()`, `StopSound()`, `PlayMusic()`, `MusicVolume()` |
| **DMD** | `DMDWidth`, `DMDHeight`, `DMDPixels`, `DMDColoredPixels` |

### Key Element Types
- **Ball**: Position, velocity, mass, radius, image, color
- **Flipper**: Position, radius, length, angles, force, `RotateToEnd()`/`RotateToStart()`
- **Light**: State (off/on/blinking), color, intensity, fader mode, shadow support
- **Plunger**: Position, fire speed, `MechPlunger`, `Pullback()`, `Fire()`, `CreateBall()`
- **Bumper**: Position, force, ring animation
- **Kicker**: `Kick(angle, speed, inclination)`, `CreateBall()`, `DestroyBall()`
- **Wall**: Hit events, elasticity, collidability, `IsDropped`

### Key Events
- `Table_Init()` — Table initialization
- `Table_Exit()` — Table teardown (PUP users must release the PuPlayer COM object here)
- `Table_KeyDown(keycode)` / `Table_KeyUp(keycode)` — Input
- `Animate()` — Visual property sync (10.8+, replaces timer-based flipper shadows)

## VPX View Setup

Two rendering modes — see [VPX View Setup](../concepts/VPX%20View%20Setup.md) for details:

### Perspective Camera (Desktop)
Traditional video game camera, used when the 'View mode' is 'Legacy' or 'Camera'. Parameters: Camera X/Y/Z, Look At, Field Of View (25-90°), lens-shift offsets, Table X/Y/Z Scale, Viewport Rotation.

### Window Projection (Pincab)
Designed for physical cabinets with TV screens. Simulates player positioned at the side. Screen size/inclination and player position live in the in-game UI 'Cabinet Settings'; 'Cabinet Autofit Mode' auto-fits, Manual exposes per-table table scales, offsets, and window top/bottom Z offsets.

## VPX Lights and Rendering

See [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md) for details.

- **Lightmaps**: Flat surfaces (classic opaque, halo transparent, custom via Flasher/Primitive)
- **Fading**: None (LED), Linear, Incandescent (physical filament temperature model at 2700K)
- **Shadows**: Dynamic raytraced between balls and lightmaps; softness follows the per-light **'Light Radius'** (10.9.0+, upstream 2026-12-07)
- **Reflections**: Direct rendering on balls (spot size follows 'Light Radius'), reflection probes (10.8+)
- **Ball shadows**: enabled per light ('Raytraced Ball Shadows'); pre-10.8 tables can auto-enable them on selected lights via the 'Ball Shadows heuristic for pre-10.8 tables' setting

## VPX Frontend

Since 10.9.0, starting VPX without arguments opens the built-in **mini frontend** (table wheel, media, `.info` editing, filters/sorting, jukebox attract mode, attract-mode **media capture**, YAML layout themes, cabinet/desktop/FSS/XR layouts) — see [VPX Frontend](../concepts/VPX%20Frontend.md).

## VPX Stereo 3D

See [VPX Stereo 3D](../concepts/VPX%20Stereo%203D.md) for details.

Supports VR headsets, 3D TVs, and anaglyph glasses. Real stereo rendering (one image per eye) in BGFX. Multiple anaglyph filter options with calibration support.

## VPX Latency

See [VPX Latency](../concepts/VPX%20Latency.md) for details.

Three types: input (<1ms target), physics/emulation (~0.5ms WPC), visual (7–10ms optimized). BGFX's multithreaded engine is key. FastFlips optimization reduces flipper latency.

## Input Devices

- [VPX Plunger Input](../concepts/VPX%20Plunger%20Input.md) — Position-based and velocity-based plunger support
- [VPX Accelerometer Input](../concepts/VPX%20Accelerometer%20Input.md) — Acceleration and velocity-based nudge
- [Open Pinball Device](../concepts/Open%20Pinball%20Device.md) — New USB HID interface for pinball cabinets

## PinMAME Integration

VPX tables use VBScript "core" scripts to interface with PinMAME for ROM emulation. PinMAME handles emulation of pinball machine CPUs (WPC, System 11, etc.) and provides lamp/solenoid callbacks and switch handling.

Helper classes: `cvpmTrough`, `cvpmSaucer`, `cvpmMagnet`, `cvpmTurnTable`, `cvpmMech`, `cvpmDropTarget`, `cvpmFlips2`, `cvpmNudge`.

## Upgrading Tables

### 10.8.0 Changes
- Parts below playfield now visible by default
- Reflections rendered differently
- Static parts adjustable during initialization
- New: ball shadows, reflection probes, `Animate()` event, playfield transparency

### 10.8.1 Changes
- Input system rewritten — must reconfigure joystick/keys
- New VR/XR space reference features (optional)
- Ball motion trail/blur moved to application settings

### 10.9.0 Changes
The development stream was **renumbered from 10.8.1 to 10.9.0** upstream 2026-11-20; the upgrade guide `Upgrading Table 10.8.1.md` is now [Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md) ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md))
- Still fully backwards compatible; input redefinition on upgrade still required
- VR space references simplified to 2 (Room + Playfield) — see [VPX VR Setup](../concepts/VPX%20VR%20Setup.md)
- Optional per-table Physics Profile 10.9 (new tables default to it) — see below
- Lights gained a per-light **'Light Radius'** (upstream 2026-12-07): loaded tables keep their reflected-spot look, but their raytraced ball shadows change (were a fixed 5 VP units) — see [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md) §Light Radius ([raw/VPX/repo/docs/Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md))

## SharedMemory API

Client-server shared memory for external applications ([DMD](../concepts/DMD.md), backglass, SpyTool) to read/write VPX state. Little Endian format. Reserved IDs: `VPVR` (server), `UDMD`, `XDMD`, `DB2S`, `SPYT`. Slot acquisition uses a handshake protocol with REQUEST_ID/ACK_ID validation.

## LiveUI

In-game editor allowing modification while a table plays. Supports orbit/pan/zoom viewport, grab/rotate/scale parts, and switching between startup state (persisted) and live state (animated). Panels live in a configurable area layout with the workspaces 'Layout', 'Library', 'Scripting', 'Backdrop', 'Blueprint'; the view kind follows the area type ('Viewport', 'Desktop Backdrop', 'Render Preview').

It runs in two modes ([raw/VPX/repo/docs/LiveUI.md](https://github.com/vpinball/vpinball/blob/master/docs/LiveUI.md)): **Tweak mode** inspects and tweaks a played table — opened from an edit session ('Table' > 'Live Table Editor' in the Win32 editor, 'Tweak Mode' in the live editor, or `F7`) or during play from the in-game UI 'Live Editor' entry (keyboard only, not in VR) — with the edited table a played copy that keeps running; **Edit mode** is the standalone table editor (`-LiveEdit`, or `-Edit` on platforms without the Win32 editor), a preview state with saving/undo/part visibility/drag-point edition.

Key shortcuts ([raw/VPX/repo/docs/LiveUI.md](https://github.com/vpinball/vpinball/blob/master/docs/LiveUI.md)):
- **G / R / S** start a **modal transform** driven by the mouse (preference 'Blender Transform Keys', `Editor.NavBlenderTransform`, default on); during it `X`/`Y`/`Z` constrain to an axis (`Shift` = plane, press again for local), digits type a value, `Enter` confirms, `Esc`/right-click cancels; `F9` adjusts the last operation. With the preference off they select the gizmo operation instead
- Edit mode: `F5` desktop play test, `Shift + F5` VR play test (the menu bar play buttons also start a **cabinet play test**), `F7` tweak mode, `Ctrl + Z` / `Ctrl + Shift + Z` (`Ctrl + Y`) undo/redo, `Ctrl + C`/`Ctrl + V` copy/paste at mouse, `Shift + D` duplicate & grab, `Ctrl + I` invert selection, `Tab` drag-point edit, `Shift + Tab` snapping, `Shift + A` add curve point else open the add-part popup
- View & panels: `Home` frame the whole table, `Ctrl + Space` maximize/restore the area under the mouse, `Ctrl + F` focus the outliner search (filters accept `t:`/`m:`/`n:` prefixes), `T` tool shelf, `N` sidebar, `Keypad /` orbit lock, `Keypad 5` perspective/orthographic, `Keypad 1/3/7` front/right/top views (`Ctrl` = back/left/bottom); `Z` cycles shading, `F` toggles the UI (fly camera)
- The legacy fly-over camera mode has been **removed** in 10.9.0, replaced by the LiveUI fly camera ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))

The InGameUI (default `F12`) also hosts the settings pages (stereo, cabinet/point-of-view, nudge sensors, audio, VR) — see [VPX View Setup](../concepts/VPX%20View%20Setup.md), [VPX Stereo 3D](../concepts/VPX%20Stereo%203D.md), [VPX Accelerometer Input](../concepts/VPX%20Accelerometer%20Input.md).

## Late-2026 Upstream Changes (10.8.1 → 10.9.0 stream)

Captured from the 2026-11 raw refresh ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [raw/VPX/repo/docs/Changelog_Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog_Scripts.txt)):

- **VPZ table pack format** — open alternative to the binary `.vpx` OLE container: a folder or `.vpz` zip holding the table as JSON documents plus untouched assets (script, images, sounds, fonts, `.glb` meshes), canonically ordered for diffing and version control; preliminary spec, marked not production-ready ([raw/VPX/repo/docs/VPZ File Format.md](https://github.com/vpinball/vpinball/blob/master/docs/VPZ%20File%20Format.md)). Core tables have been converted to VPZ folder packs; see [VPX File Layout](../concepts/VPX%20File%20Layout.md)
- **ScoreView plugin renamed to Nixie**; per-table display layouts use `.nix` files with target-display sections ([raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md)) — see [VPX Nixie Plugin](../concepts/VPX%20Nixie%20Plugin.md)
- **B2S plugin enabled by default as the backglass renderer** — the included-plugin list names 'B2S: a newer B2S renderer which supports light fading, better mech animation'; the 10.8.1-era `[Plugin.B2SLegacy]` ini key is not part of the 10.9 plugin set ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [raw/ExternalWikis/dekay-vpinball-wiki/repo/AddressableLED.md](https://github.com/dekay/vpinball-wiki/wiki/AddressableLED)) — the standalone [B2S Backglass Server](B2S%20Backglass%20Server.md) remains the external backglass app
- **Opus audio** (`Ogg Opus`, decoded by libopusfile) supported for table sounds and music
- **System scripts 3.62**: added `spike1.vbs` (Stern Spike 1), `tecnoplay.vbs`, `wpc_ph.vbs`, `p2k.vbs`, `pinheck.vbs`, `playbar.vbs`; hardcoded F4/F5/F6/F12 VPinMAME keys removed — display lock/size, dip switches and volume are now in-game UI table options (VPinMAME COM controller)
- **Mobile apps published**: App Store (iOS 26+), Google Play (Android 13+, 64-bit — briefly 14+ on 2026-12-10, walked back on 2026-12-17); Meta Quest via sideload. iOS/Android/Quest guides merged into [Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md); see [VPX Standalone](../concepts/VPX%20Standalone.md)
- **Wasm builds** supported; flasher `VideoCap` capture API deprecated
- **Per-table Physics Profile (10.8 vs 10.9)**: the table's physics properties gained a 'Physics Profile' option — existing tables keep 10.8 physics by default, the 10.9 profile enables the corrected physics engine behavior and is the default for new tables. 10.9 highlights: gates model the **actual moving wire/plate** (trigger-zone collider over the sweep between angle limits, ball-tracked contact solving) instead of static line segments, and **ramp side walls are exact sloped quads** (fixing ball escapes through dead zones on steep ramps and phantom hits under raised parts); full list of contact/friction/flipper-inertia fixes in the changelog ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-11-13/14)
- **Version renumbered 10.8.1 → 10.9.0** (upstream 2026-11-20): the changelog header is now "VP 10.9.0 Changelog", Build Differences dates the BGFX build as "introduced with version 10.9.0", and docs carry the "10.9.0 Beta" applicability footer ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md))
- **Physics Profile 10.9 refinements** (upstream 2026-11-20): gate wire/plate and spinner plate are now **pushed by ball contact under all physics profiles** (ball pushes the part ahead instead of it lagging/clipping, spinner keeps spinning after ball exit, rests on a stopped ball); 10.9-profile fixes: trigger/kicker volume edges no longer nudge the ball on Hit/Unhit, gate/spinner zones honor actual ball sizes (bigger balls no longer clip through ends), non-legacy kickers capture slow balls on raised surfaces, friction uncapped at 1, glass collider honors authored elasticity, playfield side walls under a **sloped glass** fixed, ramp-entrance duplicate collision and very-low-'Mech Strength' plunger release fixed ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **'Audit & Fix' table optimizer**: new dialog detects table errors/quirks and semi-automatically re-encodes images/sounds/music to WebP/EXR/Opus at matched-quality compression for smaller shipped tables (upstream 2026-11-20, Changelog; corroborated by the community wiki's tip ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md](https://github.com/dekay/vpinball-wiki/wiki/Troubleshooting,-Table-Fixes-&-Performance-Optimizations)))
- **Texture compression enabled by default** (BGFX, all platforms): GPU formats BC7/BC1/BC3 (ASTC/ETC2 on mobile, BC6H for HDR, RGB9E5/RG11B10F fallback) with a **per-table disk cache** that skips re-compression on reload and auto-prunes stale entries; force-disabled on DX9/GL; table loading further optimized with a closable progress loading screen ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Rendering additions** (upstream 2026-11-20): balls rendered as **analytically raytraced per pixel** (exact silhouette/shading, no mesh facets) plus raytraced true motion blur (BGFX only, not VR/headtracking), balls reflect nearby lights by bulb size/distance; AgX tonemapper matched to Blender/Godot ('punchy'/'golden' variants removed); 'Nuance'/'Lottes' CRT texture filtering with an LCD display profile (also in the Nixie/ScoreView plugin); FAAA anti-aliasing mode; MSAA in the multithreaded renderer; static parts prerendered over several frames ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Haptics & audio** (upstream 2026-11-20): optional **haptic audio output** cloning the playfield sound engine to a dedicated device for tactile transducers (off by default); gamepad rumble scaled by impact strength with per-source settings (bumper/slingshot/plunger/flipper/nudge); Arcade2TV-Pinball split audio; VPinMAME DIP-switch dialog, volume and F4/F5 keys moved into the InGameUI (with restart notice), per-source audio levels saved there
- **Editor & workflow** (upstream 2026-11-20): copy/paste between VPX instances and between the Windows editor and LiveEditor via system clipboard; LiveEditor gains reference images (real-size scans/blueprints to trace), point-edit tools (bevel/arc/add point), 'Round Wall' tool, measure mode, Blender-style sidebar & orthographic views; script editor with syntax highlighting, autocomplete, go-to-definition, F7 syntax check and two-way sync with the Windows code view; saving writes a temp file first (old table kept on failure); loading of broken/malicious table/model/image files hardened; element names matched case-insensitively, table text stored as UTF-8 ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **VR scene model revised** (upstream 2026-11-20): space references simplified from 4 (Room / Cabinet feet / Cabinet / Playfield) to 2 — the cabinet now rides inside the Playfield space — and OpenXR backends are supported **on Linux** → see [VPX VR Setup](../concepts/VPX%20VR%20Setup.md) ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md))
- **Frontend audio media** (upstream 2026-11-29): the `(Audio)` and `(AudioLaunch)` media slots accept audio files (`.mp3`/`.ogg`/`.opus`/`.wav`/`.flac`) played on the backglass sound device at the backglass volume scaled by `Frontend.TableAudioVolume`; `Frontend.TableAudio` loops the selected table's `(Audio)` while browsing, `Frontend.LaunchAudio` plays `(AudioLaunch)` once on launch → [VPX Frontend](../concepts/VPX%20Frontend.md) ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md)); the frontend was also documented as gaining media listing/deletion, filter/sort and jukebox (attract) mode, and APNG/Matroska-WebM-alpha media in the changelog write-up ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Startup wizard** (upstream 2026-11-29, InGameUI): proposed on start until finished or dismissed ('Don't ask again'), walking through display mode, physical displays, output layout, cabinet dimensions and table folders; an existing setup is offered as the starting point and outputs set up for a disconnected display are moved to a free one; re-runnable from the settings ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Win32 editor is now a pure editor** (upstream 2026-11-29): its 'Select Table on Start/on Player Close' (legacy frontend) and 'Load on Start' options were removed — tables are played from the built-in mini frontend, from an external frontend, or with `-Play`; `-Minimized`/`-ExtMinimized` are deprecated, with `-Minimized` + `-Play` still disabling the pause menu (ESC exits) and `-ExtMinimized` ignored ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Supersampling (FSAA) now uses bicubic downsampling, and is also used in VR**, replacing the VR resolution factor ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-11-29) → [VPX VR Setup](../concepts/VPX%20VR%20Setup.md)
- **Upstream documentation/README re-scoped** (upstream 2026-11-29): the project README now lists bgfx (Vulkan/Metal/DX11-12/OpenGL-ES/WebGPU) as the renderer with DX9/GL builds deprecated, the built-in frontend, the multithreaded engine with variable-refresh-rate display support, WebAssembly (web browser) builds and experimental Windows arm64, and raised table counts (1100+ real machines, 700+ original creations, 3500+ released tables incl. MODs); `docs/README.md` gained a **Frontend** index entry ([raw/VPX/repo/docs/README.md](https://github.com/vpinball/vpinball/blob/master/docs/README.md))
- **Built-in mini frontend** (upstream 2026-11-24, docs `Frontend.md`): VPX started with no command line opens a table-wheel frontend running inside the player — catalog scan cache (`table-catalog.cache`), image/APNG/video media slots, in-game-UI chrome with Play / live-edit / Table Info / Manage Media / Rescan actions, favorites-tag-manufacturer-decade filters and five sort keys, a jukebox attract mode, cabinet/desktop/FSS/XR presentations, and color-keyed theme images with a bundled `base` theme → see [VPX Frontend](../concepts/VPX%20Frontend.md) ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md))
- **Command line reworked** (upstream 2026-11-28/29): `-Edit` is cross-platform (Win32 editor on Windows editor builds, live editor elsewhere, filename optional), `-WinEdit` added, `-GLES` removed, `-Minimized`/`-ExtMinimized` deprecated and silently ignored (with `-Play`, `-Minimized` disables the pause menu so ESC exits), `-RegServer`/`-UnregServer` scoped to the Windows editor build ([raw/VPX/repo/docs/Command Line.md](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md)); the `-Minimized` behavior was re-specified upstream 2026-12-02 — with `-Play` it **disables the debugger** (the pause-menu/ESC-exit wording is gone) ([raw/VPX/repo/docs/Command Line.md](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md), [raw/VPX/repo/docs/CommandLineParameters.txt](https://github.com/vpinball/vpinball/blob/master/docs/CommandLineParameters.txt))
- **Physics Profile 10.9 finalized + conversion wizard** (upstream 2026-12-01/02): the 10.9 profile was finalized, and changing a table from 10.8 to 10.9 in the Win32/Live editors opens a **step-by-step conversion wizard** (flippers: Mass/k to keep the 10.8 behavior — default — or Strength*k for the 10.8 swing only; optional rubber friction restore; manual-check list of parts/script lines; single undo step; 10.9→10.8 only warns). The changelog gained the final wave of 10.9-profile fixes (gate angle-limit stopping, bracket side plates, high-mounted gate/spinner clearance, ball-vs-ball restitution 0.9 + friction/spin exchange, resting-ball spin heuristic disabled, flipper contact & Flipper.Mass-script fixes, contact mass handling, kicker capture formula) plus an all-profiles **flipper-precision game-freeze fix**, and [Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md) gained a dedicated **§Physics profile** section (behavior-change list, flipper-inertia k table, rubber-friction tables, conversion-wizard steps, re-test checklist) → consolidated on [VPX 10.9 Overhaul](../concepts/VPX%2010.9%20Overhaul.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Windows raw keyboard input** (upstream 2026-12-01): the keyboard is read through raw input for **lower latency**; the **'Raw Keyboard Input'** setting disables it if key-remapping tools (e.g. AutoHotkey) or external frontends misbehave (upstream 2026-12-08) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)) → [VPX Latency](../concepts/VPX%20Latency.md). Observation (upstream 2026-12-19): this line no longer appears in the 10.9.0 changelog's input section (the wording above is the older 2026-12-01/08 documentation) — no upstream doc retracts the feature itself, and the range still carries input work (`b1073da` removes a spurious log due to imprecise input timestamp without raw input)
- **Escape is now the 'Exit Game' action** (upstream 2026-12-01): the 'disable Escape key' option was removed and replaced by a regular remappable mapping — exits the table directly, or goes back in the UI/frontend ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Touch controls reworked** (upstream 2026-12-01): **13 labelled touch areas** (new: Extra Ball and Lockbar; magna saves moved below the flippers, nudge areas moved), zone names shown for a few seconds on the first table start, overlay toggleable from the in-game menu and the input settings ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)) → [VPX Standalone](../concepts/VPX%20Standalone.md)
- **VR interactive-UI panel positioning** (upstream 2026-12-01): while an interactive UI panel is shown, Align VR view / view-move keys / controller positioning adjust the **panel** instead of the table and room (panel kept upright at 16:9; placement not saved) → [VPX VR Setup](../concepts/VPX%20VR%20Setup.md) ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md))
- **Meta Quest in the 10.9.0 platform list** (upstream 2026-12-01): the changelog's standalone platform list now names Meta Quest alongside Linux/macOS/iOS/Android/Raspberry Pi/Windows/Web — corroborating the Quest sideload channel → [VPX Quest Setup](../concepts/VPX%20Quest%20Setup.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **macOS: `.vpz` registered as a document type** (upstream 2026-12-01): table packs open natively on macOS, following the 2026-11-29 SDL drop-event table opening ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **New-part defaults of the 10.9 profile** (upstream 2026-12-03): newly created parts use physics values following the **VPW (nFozzy)** settings (checked against JP's VPX Physics 2026 and the measured rubber bounce of the VPW scripts) — a **3″ flipper** (20.6 / 114.6 / 11.8, 147 VPU base to tip) with Mass 1.14 / Elasticity 0.88 / Falloff 0.15 / Friction 0.9 / Return 0.055, rubbers at 0.9 / 0.17 / 0.9, gates at **Height 56** (axle above the ball), plungers Stroke 141 / Pull Speed 0.25 / Release Speed 100, and new physics materials starting at the default wall's elasticity/friction 0.3. **Loaded tables keep their values** (fields older files lack keep their former values); the template and example tables use them, with Strength 2200 and EOS Torque 0.75 (no scripted EOS). The published tuning ranges were rewritten the same wave (Coil Ramp Up 0–3, Return 0.04–0.09, EOS Torque 0.6–0.75 over 6–10°, lower-end Strengths); the **flipper Scatter Angle is not used** by the physics → consolidated on [VPX 10.9 Overhaul](../concepts/VPX%2010.9%20Overhaul.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [raw/VPX/repo/docs/PhysicValues.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicValues.txt), [raw/VPX/repo/docs/PhysicsPM5.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicsPM5.txt))
- **Conversion wizard gained a Gates step** (upstream 2026-12-03): the 10.8→10.9 wizard now raises gates whose **bracket side plates reach into the ball** (default; 50 → 56 for a length of 100, clearing the ball by 1 VPU), and the manual-checks list also covers the **nFozzy/VPW and JP** script physics routines. On 10.9 tables the **Audit & Fix** window flags visible gates whose plates reach into the ball and offers to raise them → [VPX 10.9 Overhaul](../concepts/VPX%2010.9%20Overhaul.md) ([raw/VPX/repo/docs/Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md))
- **Frontend themes became YAML draw sequences** (upstream 2026-12-03): a theme is a `layout.yaml` (+ `layout-AR.yaml` variants) listing `media` / `text` / `wheel` / `list` elements on a normalized design canvas, with markdown text placeholders, theme fonts, and wheel bands, replacing the color-keyed layout-map images the 2026-11 frontend docs described → [VPX Frontend](../concepts/VPX%20Frontend.md) ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md))
- **Media types are open-ended** (upstream 2026-12-03): any `(Type) name.ext` file in a `medias/` folder defines a slot (case-insensitive), types beginning with `Audio` are sound media, and `(ScoreView)` joins the documented display media → [VPX Frontend](../concepts/VPX%20Frontend.md), [VPX File Layout](../concepts/VPX%20File%20Layout.md) ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), [raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md))
- **Physically based glossy rims** (upstream 2026-12-03): the environment and point-light edge term of glossy materials follows GGX/Smith masking/shadowing (rough materials such as rubbers get a faint rim, smooth ones a strong one); environment reflections blur correctly across the roughness range with an exactly computed diffuse environment step (no bright-HDR-sun artifacts, faster loading); balls pick the brightest nearby lights and no longer double reflected inserts → [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **System scripts 3.62 fix wave** (upstream 2026-12-03): `cvpmTimer.PulseSw` stacked-pulse fix (two quick spinner/bumper hits counted once), `cvpmSaucer`/`cvpmTrough` ball-stack and switch-restore fixes, `cvpmDropTarget.SolUnhit` for walls, `cvpmDips` >100 items and instance pile-up, `vpmInit` flipper-setup error reporting, `CheckScript`/`LoadScript` finding scripts next to the table, `Execute`-free delayed kicks (stutter fix), `Controller.vbs` 1.3 → [VPX Scripting](../concepts/VPX%20Scripting.md) ([raw/VPX/repo/docs/Changelog_Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog_Scripts.txt))
- **HDR pipeline rework** (upstream 2026-12-05): the SDR white level and HDR headroom are now followed **live while playing** when the OS reports them (Windows display configuration changes, Wayland compositor settings, window moved to another display; OS HDR on/off needs a restart); macOS uses the **current EDR headroom** (follows display brightness) with HDR10 SDR white at 100 nits; experimental options add **'HDR Output Format'** (scRGB/HDR10 preference), macOS **'Color Managed SDR Output'**, live-changeable **'HDR Highlight Mapping'** (ITU-R BT.2390 curve or custom spline default) and **'HDR Ancillary Windows'** (backglass/score view/topper in the playfield HDR format on HDR-mode displays); the scRGB output format is documented as **slightly slower** than HDR10 with **higher fidelity and a better-looking liveUI** (upstream 2026-12-06); upstream 2026-12-08 **promotes 'HDR Output Format' and 'HDR Highlight Mapping' out of the experimental list** and removes the 'HDR10 only' mode (default: HDR10 with scRGB fallback) → [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Gate swing defaults revised** (upstream 2026-12-05): the 10.9 new-part gate defaults gain **Gravity Factor 3 / Damping 0.975** — a faster, more realistic swing period of ~0.35 s instead of the ~1.3 s of the initial defaults (0.25 / 0.985); loaded tables keep their values → consolidated on [VPX 10.9 Overhaul](../concepts/VPX%2010.9%20Overhaul.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Build flavor scope updated** (upstream 2026-11-27): the standalone player is now offered for **all platforms including Windows** (it avoids the VBScript scanning that causes sporadic stutters, using libwinevbs), the OpenGL flavor ships a standalone player for macOS/Linux, and the OpenVR VR support of the OpenGL build is marked **removed in 10.9.0** (VR is OpenXR in BGFX) ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md))
- **Ball shadows for legacy tables** (upstream 2026-11-20): native ball shadows on certain bulb lights can be auto-enabled for pre-10.8 era tables through the 'Ball Shadows heuristic for pre-10.8 tables' setting (`Player.LegacyTableBallShadows`, default off); shadows are enabled per light with 'Raytraced Ball Shadows', and the light fading mode formerly shown as "LED" is now 'None' ('LED (None)' in the Windows editor) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [raw/VPX/repo/docs/Lights.md](https://github.com/vpinball/vpinball/blob/master/docs/Lights.md))
- **Fly-over camera removed** (upstream 2026-11-28): the legacy fly-over camera mode is gone, replaced by the LiveUI fly camera; `F6` is now "Play Table, adjusting the user settings (Camera,...)" ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [raw/VPX/repo/docs/Hotkeys.txt](https://github.com/vpinball/vpinball/blob/master/docs/Hotkeys.txt))
- **Physics Profile 10.9 tuning note** (upstream 2026-11-27): the published flipper mass/strength recommendations assume the 10.8 profile (flipper inertia modeled as a rod); under the 10.9 profile inertia follows the flipper **shape**, so keeping the 10.8 swing means scaling Strength by `3 * I_shape / r^2` ([raw/VPX/repo/docs/PhysicValues.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicValues.txt)); the 'Global Difficulty Level' is now the table Physics page's **Game Difficulty** (0-100%, player-overridable)
- **In-play keys are remappable input actions** (upstream 2026-11-24): the in-play key list is documented as defaults remappable in the in-game menu — F12 menu, ESC exit, P pause, F11 performance overlay (macOS `F1`), `F10` stereo-mode select (in VR it cycles the desktop display mode), `-`/`=` volume, keypad 5 Align VR view, `D` debugger, `O` debug balls, `Left Alt + 1` tournament file, mirror table by holding both flipper buttons at table start ([raw/VPX/repo/docs/Hotkeys.txt](https://github.com/vpinball/vpinball/blob/master/docs/Hotkeys.txt))
- **`RegistryKeys.txt` is now an ini-only-settings list** (upstream 2026-11-26): it documents settings read from `VPinballX.ini`/table `.ini` with **no UI exposure** — `PhysicsMaxLoops`, `Autostart` (delay before auto-start, needs `asenable`), `AutostartRetry`, `asenable`, `Mirror` (mirror the table left/right, nudge inputs follow; not in VR, also enabled by holding both flipper buttons at table start), `MinPhysLoopTime` (DirectX 9/OpenGL builds only). The registry-era `Exitconfirm`, `Volmod`, `PlungerFilter`, `PlungerNormalize` entries were dropped ([raw/VPX/repo/docs/RegistryKeys.txt](https://github.com/vpinball/vpinball/blob/master/docs/RegistryKeys.txt))
- **VPZ pack names round-trip** (upstream 2026-11-26): when a file name is sanitized/deduplicated, the pack document carries a `name` property with the original unique name; part groups store their space reference in `reference_space` (0 inherit, 1 playfield, 2 room), the legacy `space_reference` field being read only for compatibility ([raw/VPX/repo/docs/VPZ File Format.md](https://github.com/vpinball/vpinball/blob/master/docs/VPZ%20File%20Format.md))
- **Frontend media capture** (upstream 2026-12-07): the frontend captures a table's medias by running it in attract mode — 'Capture media' (selected table, table menu / media manager) or 'Capture all missing medias' (batch over the catalog, frontend settings' 'Media capture' section); each enabled display (playfield, backglass, score view, topper) yields an H.264 `.f4v` video or a `.webp` still (`Frontend.CaptureMode`) written to the table's `medias` folder as `(Playfield)`/`(Backglass)`/`(ScoreView)`/`(Topper)` media, replacing same-name files; the table runs muted without VR/stereo with hidden/offscreen outputs, recording after `Frontend.CaptureStartupWait` seconds of simulated attract and ending at `Frontend.CaptureVideoLength` seconds or on attract-loop detection; 'Exit Game' cancels. The engine is the new `-CaptureAttract spec.json` **JSON capture specification** ([raw/VPX/repo/docs/Command Line.md](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md) §Capture specification, [raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md) §Media capture) → [VPX Frontend](../concepts/VPX%20Frontend.md)
- **Per-light 'Light Radius'** (upstream 2026-12-07): the radius of the light emitting surface now sets both the size of the light spot reflected on the balls and the softness of the raytraced ball shadows (used to be fixed: reflections per bulb, shadows at 5 VP units); tables saved before it keep their reflection values (0.45 × bulb mesh size for bulbs, 10 VP units for other lights) but their shadows change — inserts softer, bulbs >~11 units sharper; radius 5 restores the old shadows → [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [raw/VPX/repo/docs/Lights.md](https://github.com/vpinball/vpinball/blob/master/docs/Lights.md), [raw/VPX/repo/docs/Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md) §Light radius)
- **Theme wheels gained vertical and spoke layouts** (upstream 2026-12-07): the frontend theme `wheel` element adds `orientation` (horizontal/vertical), `rotation` + `pivot` (spokes turning around a hub), `cells` (1–31, default 7) and `unselected-alpha`; the text placeholders gain `{description}`; the changelog feature bullet was rewritten to describe themes as YAML documents and the LiveEditor as "as powerful (maybe even more) as the 'old' Windows UI Editor" → [VPX Frontend](../concepts/VPX%20Frontend.md) ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), [raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **UltraDMD options moved into the in-game UI** (upstream 2026-12-07, scripts 3.62): `UltraDMD_Options.vbs` 1.1 — the UltraDMD options (full color, text color, size and position overrides) are VPX table options set on the in-game UI **'Table Options'** page; `ShowDMDOptions` is kept for existing tables and only points to that page instead of opening its own dialog → [VPX Scripting](../concepts/VPX%20Scripting.md), [DMD](../concepts/DMD.md) ([raw/VPX/repo/docs/Changelog_Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog_Scripts.txt))
- **Screen-space refraction ordering fixed** (upstream 2026-12-07, BGFX): refractions (e.g. clear ramps) show all parts behind them regardless of table order; transparent parts in front (flasher glows) draw over them; desktop backdrop displays (DMD/display flashers, textboxes) always draw on top → [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Frontend theme blur/fit and bundled vertical-carousel theme** (upstream 2026-12-08): the theme `media` element gains **`fit`** (`contain` default letterboxed / `cover` fill-and-crop) and **`blur`** (GPU-blurred variant for backdrop effects; a blurred backglass falls back to the playfield), and there is **no implicit backdrop** — a blurred background is authored as a media element, usually the first; the bundled themes are `base` plus the new **`vertical-carousel`**, and an empty or unknown `Frontend.Theme` picks `base`; aspect-ratio variants are now picked as the **nearest** one (wider preferred on ties); the changelog describes themes as selected per display → [VPX Frontend](../concepts/VPX%20Frontend.md) ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), [raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Live editor: tweak editing from play sessions + cabinet play test** (upstream 2026-12-09): the in-game UI 'Live Editor' entry is no longer limited to tables launched from the main editor (now: keyboard only, not in VR); tweak mode is also opened from an edit session ('Table' > 'Live Table Editor' in the Win32 editor, 'Tweak Mode' in the live editor, `F7`); in edit mode the menu bar play buttons start a desktop play test (`F5`), a **cabinet play test**, or a VR play test (`Shift + F5`) → LiveUI section above ([raw/VPX/repo/docs/LiveUI.md](https://github.com/vpinball/vpinball/blob/master/docs/LiveUI.md))
- **Frontend theme `attract` annotations, theme sounds and the `Logo` media type** (upstream 2026-12-10): jukebox attract mode now filters theme layouts through explicit per-element **`attract: true`** (bundled themes show the table medias but hide information, filename, wheel and wheel-guide; a wheel stays hidden unless it opts in); the theme `media` element accepts **audio files** (`.mp3`/`.ogg`/`.opus`/`.wav`/`.flac`) played through the backglass output at the table audio volume (play once, restart per start trigger — e.g. a nav sound effect); text conditional blocks gain **media-presence keys** (`{#media:Logo}…{/media:Logo}`, `{#no-media:Logo}…{/no-media:Logo}`) and **markdown images** of theme/table media; a **`Logo`** table media type (title logo) joins the conventions → [VPX Frontend](../concepts/VPX%20Frontend.md), [VPX File Layout](../concepts/VPX%20File%20Layout.md) ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), [raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md))
- **Tournament file generation reworked** (upstream 2026-12-10): tournament mode (needs locked tables) refined to be more robust — the tournament file is now generated via **'Generate Tournament File'** on the home page of the in-game menu (only listed when tournament mode is possible) or via the **'Create Tournament File'** input action (default `Left Alt + 1`, remappable in the input settings), replacing the pause menu and Lockbar + Start of 10.8 ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Android minimum raised to Android 14** (upstream 2026-12-10): the mobile guide now requires a 64-bit device running Android 14 or later (was 13) → [VPX Standalone](../concepts/VPX%20Standalone.md) ([raw/VPX/repo/docs/Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md)); the changelog highlight section now matches ('Android (14+)' in the platform list)
- **Texture-format and image-decoding wave** (upstream 2026-12-12): GPUs without BC7 that support both S3TC (BC1/BC3) and ASTC now get **ASTC 4x4** (much better looking than BC1/BC3); textures downscaled to the maximum texture size keep sizes that are **multiples of 4** (e.g. 3000×2000 becomes 2048×1364 instead of 2048×1365) so Direct3D 11/12 and WebGPU can compress them; oversized textures are downscaled **2-3× faster** as RGBA with **premultiplied alpha** (transparent-pixel colors no longer bleed into visible edges; fully transparent areas keep their colors); FreeImage now uses **libjpeg-turbo** (SIMD-accelerated: 1.2-1.4× faster loading, more accurate decoding), and greyscale JPEG textures are now treated as sRGB like all other formats (linear RGB before) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **DMDUtil gains a debug frame dump** (upstream 2026-12-12): the plugin list entry expands — besides rendering to physical DMDs (ZeDMD, …), DMDUtil can **dump the DMD frames to a folder for debugging** (original, luminance, or as sent to the devices) → [DMD](../concepts/DMD.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Cabinet autofit applies on change; viewport rotation quarter-turn-only** (upstream 2026-12-12): changing the cabinet autofit mode in the graphics settings now also **applies the fit once right away**; viewport rotation is restricted to **quarter turns (0/90/180/270) in all view modes**, other angles snapped to the nearest quarter turn → [VPX View Setup](../concepts/VPX%20View%20Setup.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Moving-plunger sink-through fixed** (upstream 2026-12-12): a heavy ball sinking through the playfield at a moving plunger tip is fixed ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Download artifact names and the Legacy/mainline build split** (upstream 2026-12-13): Build Differences.md gains a **§Download artifact names** section — the cross-platform flavor (frontend, player and full featured editor) is the default distribution with unqualified names `VPinballX-<version>-<platform>-...` (Windows player, macOS, Linux, mobile, single-board-computer and web packages), while the legacy Windows editor builds explicitly carry the 'Legacy' marker and renderer name (`VPinballX-Legacy_BGFX-...`, `VPinballX-Legacy_GL-...`, `VPinballX-Legacy_DX9-...`), are Windows only, and use the deprecated Microsoft VBScript interpreter instead of the new one → [VPX Standalone](../concepts/VPX%20Standalone.md), [VPX 10.8 to 10.9 Migration](../concepts/VPX%2010.8%20to%2010.9%20Migration.md) §Choosing a Build ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md))
- **`PlaySound` voice semantics documented** (upstream 2026-12-13): the Script API Reference spells out the loop/voice parameters — negative `loopcount` loops indefinitely, `useexisting` 0 starts a new voice (non-infinite sounds may overlap themselves) / 1 reuses the first existing voice, `restart` applies when reusing (infinite loops never overlap) → [VPX Scripting](../concepts/VPX%20Scripting.md) ([raw/VPX/repo/docs/Script API Reference.md](https://github.com/vpinball/vpinball/blob/master/docs/Script%20API%20Reference.md))
- **Serum colorization file extension in the layout tree** (upstream 2026-12-13): the FileLayout.md `serum/` entry now reads `xxx.cROMc` instead of `xxx.crz` — matching the DMD Extensions wave (bundled libserum 3.0.0 loads only `.cROMc`); the community wiki aligned the same day: its File-Layout page shows `.cROMc` only and its Altcolor page records that `.crz` support was **dropped in VPinball 10.9+ in December 2026** (citing upstream commit [`ff6a338`](https://github.com/vpinball/vpinball/commit/ff6a338bb08bd5b2f34804c7689eddc32c2a6902)) → [Altcolor](../concepts/Altcolor.md), [DMD Extensions](DMD%20Extensions.md) ([raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md), [raw/DMD-Extensions/repo/README.md](https://github.com/freezy/dmd-extensions/blob/master/README.md), [raw/ExternalWikis/dekay-vpinball-wiki/repo/Altcolor.md](https://github.com/dekay/vpinball-wiki/wiki/Altcolor))
- **BGFX CPU minimum documented** (upstream 2026-12-14): the 10.9 changelog's BGFX feature list records that x86/x64 BGFX builds (Windows, Linux, macOS) require an **SSE4.2-capable CPU** (Intel Core i 1st gen./Nehalem, AMD Bulldozer/Jaguar or newer) while the DX9 and OpenGL variants stay on SSE2 — this puts a previously build-system-only requirement into the user-facing docs (the build level had made SSE4.2 mandatory for x64 Linux/MinGW builds in the 2026-12-12 range, commit `232ad83`) → consolidated on [VPX 10.9 Overhaul](../concepts/VPX%2010.9%20Overhaul.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **DMD/segment display brightness calibration + display tonemapping rework** (upstream 2026-12-16, flagged **"CHANGED SINCE THE 10.9.0 BETAS — may need attention when updating"**): DMD and segment display brightness is now physically calibrated (1.0 = SDR white, ~200 nits) from display datasheets — plasma DMD 50 fL (170 cd/m²), LED DMD 100 fL, plasma digits 100 fL at 1/16 and 210 fL at 1/7 multiplexing — and is the luminance of a lit dot/segment whatever its color, so colored displays are no longer darker than white ones; new defaults 'Dot Brightness' 1 (plasma) / 2 (LED, was 25), segment 'Brightness' 2.5 (was 5), 'Unlit Dot Tint' 0x303030 (was 0x404040, ~30:1 lit/unlit contrast); colorized RGB DMD frames are authored for SDR and not compensated; beta-set values are kept and may need resetting or scaling (DMD by ~1/25, segment by ~1/2). The Reinhard tonemapping curve is gone for backdrop/embedded/windowed displays — all mappings keep the hue (CRT/LCD/video shown as authored, clipped at white/peak; DMD and segments linear until they fit, highest levels compressed) → [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md), [DMD](../concepts/DMD.md)
- **HDR platform scope spelled out + DMD/segment headroom** (upstream 2026-12-16): the Wide Color Gamut feature bullet now names the BGFX platforms — DirectX 11/12 and Vulkan on Windows, Vulkan on Linux/Wayland, Metal on macOS (was "BGFX using DirectX output only"); 'HDR Ancillary Windows' notes that DMD and segment displays use the HDR headroom above the SDR white level → [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md)
- **Display brightness calibration refined + display colors follow the emitters** (upstream 2026-12-17): the plasma-profile DMD 'Dot Brightness' default is revised from 1 to **0.85**; DMD/segment displays shown at their level if the output can show it, otherwise **all levels are scaled alike** (keeping the shades apart); a new per-profile **'Color Fade'** setting (0–1) fades towards white when the output cannot match the maximum brightness; DMD dots are raised to emit the light of the uniform dots their brightness is calibrated for (darkened at their border by 'Dot Sharpness'), and **'Diffuse Glow'** now carries exactly the light of the dots/segments (1 = the glass only spreads it; default 1, was 0.1) → [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md), [DMD](../concepts/DMD.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Frontend: embedded ancillary outputs pause while browsing** (upstream 2026-12-17): outputs configured as embedded in the playfield are not composited while browsing the frontend (the frontend owns the playfield window) — still configurable from the display settings with a test card previewing their area, active again when playing a table; separate ancillary windows keep showing their media while browsing → [VPX Frontend](../concepts/VPX%20Frontend.md) ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md))
- **Android minimum walked back to 13** (upstream 2026-12-17): a bgfx bump re-added Android 13 support and Mobile.md now requires a 64-bit device running **Android 13** or later again (the 2026-12-10 raise to 14 is reverted) → [VPX Standalone](../concepts/VPX%20Standalone.md) ([raw/VPX/repo/docs/Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md))
- **Display calibration gains an HDR reproduction recommendation** (upstream 2026-12-19): the 10.9.0 changelog's calibration block adds a NOTE — to get a physically plausible/correct reproduction of DMDs or segments, use an **HDR display** (with large headroom), leave all profile values at their default and enable **'HDR Ancillary Windows'**; the block heading is reworded from "CHANGED SINCE THE 10.9.0 BETAS" to "CHANGED SINCE 10.9.0 BETA1/2" → [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **'Unlit Dot Tint' defaults split per display family** (upstream 2026-12-20): the 10.9.0 changelog's calibration block revises the Unlit Dot Tint default — **0x2E2E2E for the plasma profiles** (the 2026-12-16 wave had set 0x303030; 0x404040 before the wave), matching the 30:1 lit/unlit contrast of plasma DMDs, and newly **0x141414 for the LED profiles** (less room light reflected by their black board and mask) → [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md), [DMD](../concepts/DMD.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Windows 8 is the new minimum Windows version** (upstream 2026-12-21): the 10.9.0 changelog gains a platform-support line — **Windows 8 is now the minimum required version**, Windows 10 recommended and Windows 11 even better; compiling for Windows 7 remains supported in principle using Visual Studio 2022. The same wave re-enables Windows 8/8.1 support by replacing Windows-10-specific thread-naming APIs with a portable implementation (upstream commit [`e3ca364`](https://github.com/vpinball/vpinball/commit/e3ca364548d35d1ec392419e25365577c897fc17)) → consolidated on [VPX 10.9 Overhaul](../concepts/VPX%2010.9%20Overhaul.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Capture view mode default + frontend `hint-bar` theme element** (upstream 2026-12-22): the capture spec's `playfieldViewMode` replaces `default` (table default) with **`system`** (system play mode) as the default value, and `Frontend.CapturePlayfieldViewMode` correspondingly reads 0 = system play mode with **cabinet (2)** marked as the default; Frontend.md's theme layout gains a **`hint-bar`** element — the standard bottom input hint bar drawn full width at the display's bottom edge when the draw sequence reaches the item, no `rect`, omitting the item hides the bar (the layout example shows it with `attract: true`) → [VPX Frontend](../concepts/VPX%20Frontend.md) ([raw/VPX/repo/docs/Command Line.md](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md), [raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md))

## See Also

- [VPX Scripting](../concepts/VPX%20Scripting.md) — Full scripting API reference
- [VPX View Setup](../concepts/VPX%20View%20Setup.md) — Camera and projection configuration
- [VPX Lights and Rendering](../concepts/VPX%20Lights%20and%20Rendering.md) — Lighting system details
- [VPX Stereo 3D](../concepts/VPX%20Stereo%203D.md) — 3D rendering modes
- [VPX Latency](../concepts/VPX%20Latency.md) — Input-to-display latency optimization
- [B2S Backglass Server](B2S%20Backglass%20Server.md) — Backglass display
- [DirectOutput Framework](DirectOutput%20Framework.md) — Hardware feedback
- [Pincab Setup](../concepts/Pincab%20Setup.md) — Physical cabinet configuration
- [DMD](../concepts/DMD.md) — Digital Message Display
- [VPX Standalone](../concepts/VPX%20Standalone.md) — Cross-platform builds (Linux/macOS/iOS/Android/Batocera)
- [VPX Frontend](../concepts/VPX%20Frontend.md) — Built-in mini frontend (table wheel, themes, jukebox)
- [VPX File Layout](../concepts/VPX%20File%20Layout.md) — Per-table layout, config paths, search priority
- [VPX Debugging](../concepts/VPX%20Debugging.md) — Bisecting regressions, logs, crash reporting
- [VPX VR Setup](../concepts/VPX%20VR%20Setup.md) — Operational VR configuration


