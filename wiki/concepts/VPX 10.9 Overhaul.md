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
- **Flipper tuning changes**: published 10.8 flipper mass/strength values assume rod-modeled inertia; under 10.9 inertia follows the flipper **shape**. With `k = 3 * I_shape / r²` (≈0.90 for the default flipper), **Mass / k** keeps both the 10.8 swing and ball response, **Strength * k** only the 10.8 swing; the conversion wizard applies Mass / k by default ([raw/VPX/repo/docs/PhysicValues.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicValues.txt), upstream 2026-11-27, guidance rewritten with the wizard upstream 2026-12-02)
- The former 'Global Difficulty Level' is now the table Physics page's **Game Difficulty** (0–100%, player-overridable)

### 10.9 Profile Finalization Wave (upstream 2026-12-01/02)

- Gates: a wire/plate pushed against its **angle limit** now stops the ball (wedges under it / slight rebound with the gate's own elasticity/friction/scatter) instead of letting it pass; **bracket side plates** of visible gates collide in place of the thin axis-end posts (invisible gates get no bracket collider); high-mounted gates/spinners let balls pass below them; script-set `Gate.TwoWay` also opens/closes the closed side of a one-way gate ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [raw/VPX/repo/docs/Script API Reference.md](https://github.com/vpinball/vpinball/blob/master/docs/Script%20API%20Reference.md))
- **Ball vs ball collisions**: restitution 0.9 (was 0.8, hardened steel), friction added (spin exchange), overlap correction split by mass, stacked balls no longer jitter at high table gravity
- The **resting-ball spin-damping heuristic is disabled** — contact friction bleeds resting spin (a pinned ball keeps spinning ~10× longer; spinning balls can roll off posts/scoop edges)
- Flipper contact fixes: full flipper friction for sliding/cradled balls, support for balls on swinging flippers and flippers held on their stops; `Flipper.Mass` set by script survives physics updates (previously reverted to the editor value on e.g. OverridePhysics)
- Contact mass handling fixed (non-default-mass balls rest/roll like default ones); a fast ball slightly inside a wall corner / ramp edge is now hit; non-legacy **kicker capture** on raised surfaces uses surface height + ball radius × HitAccuracy
- Fix for a **game freeze due to a flipper precision issue** (all profiles); OpenGL stereo SMAA support (deprecated GL build)

Under **all** profiles, gate wire/plate and spinner plate are pushed by ball contact (upstream 2026-11-20) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)).

### Physics-Profile Conversion Wizard (upstream 2026-12-01/02)

Changing a table from 10.8 to 10.9 in the Win32 or Live editor opens a **step-by-step conversion wizard** — a single undo step, nothing applied before 'Apply' (not available while inspecting a running table in the Live editor): Introduction → **Flippers** (Keep the 10.8 flipper (default): Mass / k; Keep the 10.8 swing only: Strength * k; Use the 10.9 flipper as is) → **Rubbers** (optionally restore 10.8 collision friction of elastic rubbers by dividing friction by (1 + elasticity)) → **Manual checks** (parts/script lines to review: gates, spinners, kickers, script writes to Flipper.Mass/Strength, Gate.TwoWay, Kicker.HitAccuracy, nFozzy/Roth physics routines) → **Review/Apply**, followed by a re-test checklist with a copyable report. Flippers using a global physics set (Override Physics) are not converted (values live in application settings). Changing back from 10.9 to 10.8 only warns about elements to re-tweak. The upgrade guide gained a dedicated **§Physics profile** section with the full 10.8→10.9 behavior-change list, the flipper-inertia k table, the rubber-friction speed tables and the re-test checklist ([raw/VPX/repo/docs/Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md)).

## VR: OpenXR Only

- OpenVR support of the OpenGL build is **removed in 10.9.0**; VR is OpenXR in BGFX ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md), upstream 2026-11-27)
- Space references simplified to **2 spaces** (Room + Playfield) — full model on [VPX VR Setup](VPX%20VR%20Setup.md)
- The in-game UI is fully supported in VR on a **panel fixed in space**, operated by pointing/clicking with the controllers; while the interactive panel is shown, the view-positioning actions retarget to the panel (Align VR view, view-move keys, controller-positioning at 16:9 ratio) — details on [VPX VR Setup](VPX%20VR%20Setup.md) ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md), upstream 2026-12-01)

## Input Reworks in 10.9

- On Windows the keyboard is read through **raw input** (lower latency); the **'Raw Keyboard Input'** setting disables it if input-remapping tools (e.g. AutoHotkey) misbehave ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-12-01)
- The 'disable Escape key' option is gone: Escape is a regular remappable action, **Exit Game** (exits the table directly, or goes back in the UI/frontend)
- **Touch controls reworked**: 13 labelled touch areas (new: Extra Ball and Lockbar; magna saves moved below the flippers, nudge areas moved); zone names shown for a few seconds on first table start, overlay toggleable from the in-game menu and the input settings — see [VPX Standalone](VPX%20Standalone.md)
- **Meta Quest** is listed in the 10.9.0 platform list of the standalone player — see [VPX Quest Setup](VPX%20Quest%20Setup.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-12-01)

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
