# VPX 10.9 Overhaul

Visual Pinball X 10.9 is the BGFX-based overhaul of the engine: new renderer, rebuilt physics, OpenXR-only VR, an in-game frontend, and in-game sensor/editor UI. The development stream was renumbered from 10.8.1 to 10.9.0 upstream 2026-11-20 ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md)). This page consolidates what belongs to which version line.

## Version Lines

| | 10.8 line | 10.9 line |
|---|---|---|
| Status | Stable releases (up to 10.8.0) | Development stream, renamed from 10.8.1 on 2026-11-20 |
| Renderer | DirectX 9 (reference, deprecated), OpenGL (deprecated) | **BGFX** (Vulkan/Metal/D3D11-12/GL/WebGPU) |
| VR | OpenVR in the OpenGL build (**removed in 10.9.0**) | OpenXR in BGFX only |
| Physics | Legacy profile (default for existing tables) | Optional per-table **Physics Profile 10.9**; default for new tables |
| Frontend | External (PinUp, VPinFE,…) | Built-in mini frontend (started with no arguments) |
| Table optimizer | Community path: vpxtool `optimize` | Built-in LiveUI **Audit & Fix** re-encode optimizer |

- 10.9 remains **fully backwards compatible** with 10.8 tables; input redefinition on upgrade is still required ([raw/VPX/repo/docs/Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md))
- Official upgrade guide: [Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md) (was `Upgrading Table 10.8.1.md`) ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md))
- Docs carry a "10.9.0 Beta" applicability footer ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))

## Rendering (BGFX)

The 10.9 flagship flavor is BGFX: multithreaded engine, HDR display support, real stereo rendering, and additional output windows ([raw/VPX docs](https://github.com/vpinball/vpinball/tree/master/docs)) — details on [VPX Lights and Rendering](VPX%20Lights%20and%20Rendering.md), [VPX Stereo 3D](VPX%20Stereo%203D.md), [VPX Latency](VPX%20Latency.md).

- Balls are **analytically raytraced per pixel** (exact silhouette/shading, no mesh facets) with raytraced true motion blur in BGFX (not in VR/headtracking); balls reflect nearby lights per bulb size/distance — 10.9.0+ ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Ball latency compensation is automatic** (rendered at the predicted display position, no user setting) as of the 10.9.0 docs ([raw/VPX/repo/docs/Latency.md](https://github.com/vpinball/vpinball/blob/master/docs/Latency.md))

## Physics Profile 10.9

Tables gained a per-part-group **'Physics Profile'** option: existing tables keep 10.8 physics; **10.9** is the default for new tables ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-11-13/14).

10.9-profile highlights:
- Gates model the **actual moving wire/plate** (trigger-zone collider over the sweep between angle limits, ball-tracked contact solving) instead of static line segments
- **Ramp side walls are exact sloped quads** (fixes ball escapes through dead zones on steep ramps and phantom hits under raised parts)
- Trigger/kicker volume edges no longer nudge the ball on Hit/Unhit; gate/spinner zones honor actual ball sizes; non-legacy kickers capture slow balls on raised surfaces; friction uncapped at 1; glass collider honors authored elasticity; side walls under a sloped glass fixed; ramp-entrance duplicate collision and very-low-'Mech Strength' plunger release fixed (upstream 2026-11-20)
- **Flipper tuning changes**: published 10.8 flipper mass/strength values assume rod-modeled inertia; under 10.9 inertia follows the flipper **shape**, so keeping the 10.8 swing means scaling Strength by `3 * I_shape / r^2` ([raw/VPX/repo/docs/PhysicValues.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicValues.txt), upstream 2026-11-27)
- The former 'Global Difficulty Level' is now the table Physics page's **Game Difficulty** (0–100%, player-overridable)

Under **all** profiles, gate wire/plate and spinner plate are pushed by ball contact (upstream 2026-11-20) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)).

## VR: OpenXR Only

- OpenVR support of the OpenGL build is **removed in 10.9.0**; VR is OpenXR in BGFX ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md), upstream 2026-11-27)
- Space references simplified to **2 spaces** (Room + Playfield) — full model on [VPX VR Setup](VPX%20VR%20Setup.md)

## In-Game UI

- **Built-in mini frontend**: starting VPX with no arguments opens the table wheel / media / filters / jukebox frontend ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), added upstream 2026-11-24) — see [VPX Frontend](VPX%20Frontend.md)
- **In-game sensor dialogs** (InGameUI, default `F12`) configure plunger and accelerometer/nuke sensors with immediate apply; the pre-10.9 editor-Keys workflow is historic — see [VPX Plunger Input](VPX%20Plunger%20Input.md), [VPX Accelerometer Input](VPX%20Accelerometer%20Input.md)
- LiveUI: the legacy fly-over camera mode was **removed in 10.9.0**, replaced by the LiveUI fly camera ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- LiveUI **Audit & Fix** re-encodes table assets (built-in optimizer; vpxtool `optimize` stays the 10.8-compatible community path) ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md](https://github.com/dekay/vpinball-wiki/wiki/Troubleshooting,-Table-Fixes-&-Performance-Optimizations))

## Formats & Stack Changes in the 10.9 Stream

- **VPZ** table pack format (folder/`.vpz` zip of JSON + untouched assets) — see [VPX File Layout](VPX%20File%20Layout.md)
- **ScoreView → Nixie** plugin (`.nix` layouts) — see [VPX Nixie Plugin](VPX%20Nixie%20Plugin.md); **B2S plugin enabled by default as backglass renderer** (10.8.1-era `[Plugin.B2SLegacy]` key not in the 10.9 plugin set)
- **Opus audio** (`Ogg Opus`, libopusfile) for table sounds/music
- **System scripts 3.62**: `spike1.vbs` (Stern Spike 1), `tecnoplay.vbs`, `wpc_ph.vbs`, `p2k.vbs`, `pinheck.vbs`, `playbar.vbs`; hardcoded F4/F5/F6/F12 VPinMAME keys removed — display lock/size, dips and volume moved to in-game table options ([raw/VPX/repo/docs/Changelog_Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog_Scripts.txt))
- **Standalone player for all platforms including Windows** (libwinevbs avoids VBScript scanning stutters); mobile apps published (iOS 26+, Android 13+, Quest sideload) — see [VPX Standalone](VPX%20Standalone.md) ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md), upstream 2026-11-27)

## See Also
- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — project page, incl. the chronological late-2026 change log
- [VPX VR Setup](VPX%20VR%20Setup.md) · [VPX Frontend](VPX%20Frontend.md) · [VPX Latency](VPX%20Latency.md) · [VPX Lights and Rendering](VPX%20Lights%20and%20Rendering.md)
- [VPX Plunger Input](VPX%20Plunger%20Input.md) · [VPX Accelerometer Input](VPX%20Accelerometer%20Input.md) · [VPX File Layout](VPX%20File%20Layout.md) · [VPX Standalone](VPX%20Standalone.md) · [VPX Nixie Plugin](VPX%20Nixie%20Plugin.md)
- [VPX Scripting](VPX%20Scripting.md) — 10.9 scripting/API changes
- [VPX Quest Setup](VPX%20Quest%20Setup.md) — Native Meta Quest (Quest 3): sideload, table transfer, controller/haptics, passthrough
