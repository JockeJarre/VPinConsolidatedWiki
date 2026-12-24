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
- **Windows 8 is the new minimum Windows version** (10.9.0 changelog, upstream 2026-12-21): Windows 10 is recommended, Windows 11 even better; compiling for Windows 7 remains supported in principle using Visual Studio 2022 (same changelog block: ancient-Windows/XP support for the DX9 build was removed, and the C++20 language set requires Visual Studio 2019 or newer to build) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))

## Rendering (BGFX)

The 10.9 flagship flavor is BGFX: multithreaded engine, HDR display support, real stereo rendering, and additional output windows ([raw/VPX docs](https://github.com/vpinball/vpinball/tree/master/docs)) — details on [VPX Lights and Rendering](VPX%20Lights%20and%20Rendering.md), [VPX Stereo 3D](VPX%20Stereo%203D.md), [VPX Latency](VPX%20Latency.md).

- Balls are **analytically raytraced per pixel** (exact silhouette/shading, no mesh facets) with raytraced true motion blur in BGFX (not in VR/headtracking); balls reflect nearby lights per bulb size/distance — 10.9.0+ ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- x86/x64 BGFX builds (Windows, Linux, macOS) require an **SSE4.2-capable CPU** (Intel Core i 1st gen./Nehalem, AMD Bulldozer/Jaguar or newer); the DX9 and OpenGL variants stay on SSE2 (changelog feature list, upstream 2026-12-14) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **DMD and segment display brightness is physically calibrated** (flagged "changed since the 10.9.0 betas", upstream 2026-12-16, refined 2026-12-17): 1.0 = SDR white (~200 nits) from display datasheets, new 'Dot Brightness' / segment 'Brightness' / 'Unlit Dot Tint' defaults, and the Reinhard display tonemapping curve replaced by hue-preserving mappings — refined with a per-profile **'Color Fade'** setting (fade towards white when the output can't reach the brightness) and alike level scaling — beta-set values are kept and may need resetting/scaling; upstream 2026-12-19 adds the recommendation to use an **HDR display** (large headroom) with all profile values at their default plus **'HDR Ancillary Windows'** for a physically plausible/correct DMD/segment reproduction → [VPX Lights and Rendering](VPX%20Lights%20and%20Rendering.md)
- **Ball latency compensation is automatic** (rendered at the predicted display position, no user setting) as of the 10.9.0 docs ([raw/VPX/repo/docs/Latency.md](https://github.com/vpinball/vpinball/blob/master/docs/Latency.md))

## Physics Profile 10.9

Tables gained a per-part-group **'Physics Profile'** option: existing tables keep 10.8 physics; **10.9** is the default for new tables ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-11-13/14).

10.9-profile highlights:
- Gates model the **actual moving wire/plate** (trigger-zone collider over the sweep between angle limits, ball-tracked contact solving) instead of static line segments
- **Ramp side walls are exact sloped quads** (fixes ball escapes through dead zones on steep ramps and phantom hits under raised parts)
- Trigger/kicker volume edges no longer nudge the ball on Hit/Unhit; gate/spinner zones honor actual ball sizes; non-legacy kickers capture slow balls on raised surfaces; friction uncapped at 1; glass collider honors authored elasticity; side walls under a sloped glass fixed; ramp-entrance duplicate collision and very-low-'Mech Strength' plunger release fixed (upstream 2026-11-20)
- **Flipper tuning changes**: published 10.8 flipper mass/strength values assume rod-modeled inertia; under 10.9 inertia follows the flipper **shape**. With `k = 3 * I_shape / r²`, **Mass / k** keeps both the 10.8 swing and ball response, **Strength * k** only the 10.8 swing; the conversion wizard applies Mass / k by default. k ≈ 0.88 for the new 3″ default flipper (20.6 / 11.8 / 114.6) and 0.90 for the former default (21.5 / 13 / 130) ([raw/VPX/repo/docs/PhysicValues.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicValues.txt), upstream 2026-11-27, guidance rewritten with the wizard upstream 2026-12-02, new flipper geometry upstream 2026-12-03)
- The **flipper Scatter Angle is not used** by the physics — there is no random deflection off a flipper ([raw/VPX/repo/docs/PhysicValues.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicValues.txt), [raw/VPX/repo/docs/PhysicsPM5.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicsPM5.txt), upstream 2026-12-03)
- The former 'Global Difficulty Level' is now the table Physics page's **Game Difficulty** (0–100%, player-overridable)

### 10.9 Profile Finalization Wave (upstream 2026-12-01/02)

- Gates: a wire/plate pushed against its **angle limit** now stops the ball (wedges under it / slight rebound with the gate's own elasticity/friction/scatter) instead of letting it pass; **bracket side plates** of visible gates collide in place of the thin axis-end posts (invisible gates get no bracket collider); high-mounted gates/spinners let balls pass below them; script-set `Gate.TwoWay` also opens/closes the closed side of a one-way gate ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [raw/VPX/repo/docs/Script API Reference.md](https://github.com/vpinball/vpinball/blob/master/docs/Script%20API%20Reference.md))
- **Gate bracket plates reach into the ball** at the former default height: the side plates extend 5% of the gate length *below* the axle, so with the axle at about ball height (Height 50, the pre-10.9 default) a ball passing near an end of the gate catches a plate — a ball running along an orbit wall past the end of a gate at Height 50 loses about a third of its speed. A real gate's axle sits **above** the ball (ball + wire radius, ≈28 mm ≈ 52 VPU) so the ball passes below the swung wire, which the former default 50 did not honor: gates are now raised, new gates **default to Height 56** ([raw/VPX/repo/docs/Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md), upstream 2026-12-03). The wizard raises such gates so the plates clear the ball by 1 VPU (50 → 56 for a length of 100), including invisible gates and gates with no shown bracket (whose plates would collide once shown); on 10.9 tables the **Audit & Fix** window flags visible gates whose plates reach into the ball and offers to raise them. The VPX gate proportions (wire width/depth, plate spacing) match a real Bally/Williams one-way gate; not modeled: the lower part of a real bracket down to its mounting feet outside the lane, so a ball in a lane wider than the gate passes below the raised plates ([raw/VPX/repo/docs/Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md))
- **Ball vs ball collisions**: restitution 0.9 (was 0.8, hardened steel), friction added (spin exchange), overlap correction split by mass, stacked balls no longer jitter at high table gravity
- The **resting-ball spin-damping heuristic is disabled** — contact friction bleeds resting spin (a pinned ball keeps spinning ~10× longer; spinning balls can roll off posts/scoop edges)
- Flipper contact fixes: full flipper friction for sliding/cradled balls, support for balls on swinging flippers and flippers held on their stops; `Flipper.Mass` set by script survives physics updates (previously reverted to the editor value on e.g. OverridePhysics)
- Contact mass handling fixed (non-default-mass balls rest/roll like default ones); a fast ball slightly inside a wall corner / ramp edge is now hit; non-legacy **kicker capture** on raised surfaces uses surface height + ball radius × HitAccuracy
- Fix for a **game freeze due to a flipper precision issue** (all profiles); OpenGL stereo SMAA support (deprecated GL build)

Under **all** profiles, gate wire/plate and spinner plate are pushed by ball contact (upstream 2026-11-20) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)).

### Physics-Profile Conversion Wizard (upstream 2026-12-01/02)

Changing a table from 10.8 to 10.9 in the Win32 or Live editor opens a **step-by-step conversion wizard** — a single undo step, nothing applied before 'Apply' (not available while inspecting a running table in the Live editor): Introduction → **Flippers** (Keep the 10.8 flipper (default): Mass / k; Keep the 10.8 swing only: Strength * k; Use the 10.9 flipper as is) → **Rubbers** (optionally restore 10.8 collision friction of elastic rubbers by dividing friction by (1 + elasticity)) → **Gates** (raise the gates whose bracket plates reach into the ball — default, added upstream 2026-12-03) → **Manual checks** (parts/script lines to review: gates, spinners, kickers, flippers using a global physics set, script writes to Flipper.Mass/Strength, Gate.TwoWay, Kicker.HitAccuracy, nFozzy/VPW, Roth and JP physics routines — the JP routines added upstream 2026-12-03) → **Review/Apply**, followed by a re-test checklist with a copyable report. In the Live editor, picking a listed item selects the offending part or script line. Flippers using a global physics set (Override Physics) are not converted (values live in application settings). Changing back from 10.9 to 10.8 only warns about elements to re-tweak (incl. the gates raised by the wizard). The upgrade guide gained a dedicated **§Physics profile** section with the full 10.8→10.9 behavior-change list, the flipper-inertia k table, the rubber-friction speed tables and the re-test checklist ([raw/VPX/repo/docs/Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md)).

### New-Part Defaults of the 10.9 Profile (upstream 2026-12-03, gate swing defaults revised 2026-12-05)

**Newly created** parts use new defaults; **loaded tables keep their values** (fields missing in older files keep their former values). The template and example tables follow the new values ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [raw/VPX/repo/docs/PhysicValues.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicValues.txt), [raw/VPX/repo/docs/Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md)):

| Part | New default | Former default |
|---|---|---|
| Flipper size | 3″ bat: base radius 20.6 / length 114.6 / end radius 11.8 (**147 VPU** base to tip) | 21.5 / 130 / 13 |
| Flipper physics | Mass **1.14**, Elasticity 0.88, Elasticity Falloff 0.15, Friction 0.9, Return 0.055 | Mass 1, Elasticity 0.8, Falloff 0.43, Friction 0.6, Return 0.058 |
| Rubber | Elasticity 0.9, Falloff 0.17, Friction 0.9 | 0.8, Falloff 0.3–0.4, Friction 0.5–0.6 |
| Post rubber | Elasticity 0.9, Falloff 0.15, Friction 0.9 | 0.65–0.75, Friction 0.65 |
| Gate | Height **56** (axle above the ball), Gravity Factor **3** / Damping **0.975** (swing period ~0.35 s like a real gate) | Height 50, Gravity Factor 0.25 / Damping 0.985 (~1.3 s swing) |
| Plunger | Stroke 141 (3″), Pull Speed 0.25, Release Speed 100 | Stroke 80, Pull Speed 5, Release Speed 80 |
| New physics materials (incl. mesh imports) | physics of a default wall: elasticity/friction **0.3** | 0 (no bounce, no grip) |

- The gate swing defaults were revised two days after the defaults wave (upstream 2026-12-05): new gates use **Gravity Factor 3 / Damping 0.975** for a faster, more realistic swing period of ~0.35 s (the initial 10.9 defaults of 0.25 / 0.985 swung at ~1.3 s); **older tables keep their values** ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- The flipper and rubber defaults follow the **VPW (nFozzy) settings**, checked against **JP's VPX Physics 2026** (docs `JP's VPX Physics 2026*`): same flipper size, mass and friction, slightly lower elasticity, falloff and return; the rubber values are the **measured rubber bounce** of the VPW scripts. VPW's flipper Mass 1 is tuned on the 10.8 rod inertia — **1.14 gives the same swing under the 10.9 shape inertia** (Mass / k) ([raw/VPX/repo/docs/PhysicValues.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicValues.txt), upstream 2026-12-03)
- Template/example tables pair the new flippers with **Strength 2200** and **EOS Torque 0.75** (no scripted EOS handling) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- Rubber falloff: the measured bounce is 0.97 at 3.8 VPU/VPT, 0.87 at 16, 0.64 at 56; JP uses 0.25–0.45 for short to long bands ([raw/VPX/repo/docs/PhysicValues.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicValues.txt))

Recommended tuning ranges, rewritten the same wave ([raw/VPX/repo/docs/PhysicValues.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicValues.txt), [raw/VPX/repo/docs/PhysicsPM5.txt](https://github.com/vpinball/vpinball/blob/master/docs/PhysicsPM5.txt), upstream 2026-12-03):

- **Strength** 1200–1800 for EM tables, 2200–2800 for modern ones — measured flipper shots run *faster* than real ones, so prefer the lower end
- **Return Strength** 0.04–0.09 (lower for later eras); **Coil Ramp Up** 0–3 (was 2.4–3.5)
- **EOS Torque** 0.6–0.75 over 6–10 degrees — the 0.275–0.3 of the VPW settings need their scripts, otherwise the held flipper feels springy
- Rubbers keep **Scatter Angle 5**; the table Physics page **Game Difficulty** should be kept low (10–20%) for global control, with element scatter at 5

## VR: OpenXR Only

- OpenVR support of the OpenGL build is **removed in 10.9.0**; VR is OpenXR in BGFX ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md), upstream 2026-11-27)
- Space references simplified to **2 spaces** (Room + Playfield) — full model on [VPX VR Setup](VPX%20VR%20Setup.md)
- The in-game UI is fully supported in VR on a **panel fixed in space**, operated by pointing/clicking with the controllers; while the interactive panel is shown, the view-positioning actions retarget to the panel (Align VR view, view-move keys, controller-positioning at 16:9 ratio) — details on [VPX VR Setup](VPX%20VR%20Setup.md) ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md), upstream 2026-12-01)

## Input Reworks in 10.9

- On Windows the keyboard is read through **raw input** (lower latency); the **'Raw Keyboard Input'** setting disables it if input-remapping tools (e.g. AutoHotkey) or external frontends misbehave ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-12-01/2026-12-08). Observation (upstream 2026-12-19): the raw-keyboard line no longer appears in the 10.9.0 changelog's input list — no upstream doc retracts the feature itself
- The 'disable Escape key' option is gone: Escape is a regular remappable action, **Exit Game** (exits the table directly, or goes back in the UI/frontend)
- The 'Extra Ball' input action is now **'Extra Ball / Buy-In'**: the machine's buy-in button (`keyFront` in table scripts), default key `2` (was `B` in the betas); mapped cabinet buttons (e.g. the Open Pinball Device buy-in button, gamepads) reach the tables' buy-in again **as in 10.8**, and beta-era mappings of the action are kept and now trigger the buy-in. VPinMAME's debug 'add/remove ball' (`keyAddBall`) is back on the non-mappable `B` key as in 10.8; `VPMKeys.vbs` 3.62 aligns `keyFront`/`keyAddBall` with the action (upstream 2026-12-23) — see [VPX Scripting](VPX%20Scripting.md), [Open Pinball Device](Open%20Pinball%20Device.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [raw/VPX/repo/docs/Changelog_Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog_Scripts.txt))
- **Touch controls reworked**: 13 labelled touch areas (new: Extra Ball and Lockbar; magna saves moved below the flippers, nudge areas moved); zone names shown for a few seconds on first table start, overlay toggleable from the in-game menu and the input settings — see [VPX Standalone](VPX%20Standalone.md)
- **Meta Quest** is listed in the 10.9.0 platform list of the standalone player — see [VPX Quest Setup](VPX%20Quest%20Setup.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-12-01)

## In-Game UI

- **Built-in mini frontend**: starting VPX with no arguments opens the table wheel / media / filters / jukebox frontend, including **attract-mode media capture** of the playfield / backglass / score view / topper medias (upstream 2026-12-07) ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), added upstream 2026-11-24) — see [VPX Frontend](VPX%20Frontend.md)
- **In-game sensor dialogs** (InGameUI, default `F12`) configure plunger and accelerometer/nuke sensors with immediate apply; the pre-10.9 editor-Keys workflow is historic — see [VPX Plunger Input](VPX%20Plunger%20Input.md), [VPX Accelerometer Input](VPX%20Accelerometer%20Input.md)
- LiveUI: the legacy fly-over camera mode was **removed in 10.9.0**, replaced by the LiveUI fly camera ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- LiveUI **Audit & Fix** re-encodes table assets (built-in optimizer; vpxtool `optimize` stays the 10.8-compatible community path) ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md](https://github.com/dekay/vpinball-wiki/wiki/Troubleshooting,-Table-Fixes-&-Performance-Optimizations))

## Migrating from a 10.8 Installation

The community wiki maintains a player-side transition walkthrough (installing an Actions build beside 10.8, the startup wizard, `-edit` for the classic editor, plugin enable/legacy paths, per-table B2S DMD placement, alias/`user`-folder/Pinemhi edge cases) → [VPX 10.8 to 10.9 Migration](VPX%2010.8%20to%2010.9%20Migration.md) ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install), 2026-12-05).

## Formats & Stack Changes in the 10.9 Stream

- **VPZ** table pack format (folder/`.vpz` zip of JSON + untouched assets) — see [VPX File Layout](VPX%20File%20Layout.md)
- **ScoreView → Nixie** plugin (`.nix` layouts) — see [VPX Nixie Plugin](VPX%20Nixie%20Plugin.md); **B2S plugin enabled by default as backglass renderer** (10.8.1-era `[Plugin.B2SLegacy]` key not in the 10.9 plugin set)
- **Opus audio** (`Ogg Opus`, libopusfile) for table sounds/music
- **System scripts 3.62**: `spike1.vbs` (Stern Spike 1), `tecnoplay.vbs`, `wpc_ph.vbs`, `p2k.vbs`, `pinheck.vbs`, `playbar.vbs`; hardcoded F4/F5/F6/F12 VPinMAME keys removed — display lock/size, dips and volume moved to in-game table options ([raw/VPX/repo/docs/Changelog_Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog_Scripts.txt))
- **Standalone player for all platforms including Windows** (libwinevbs avoids VBScript scanning stutters); mobile apps published (iOS 26+, Android 13+ — briefly 14+ on 2026-12-10, walked back 2026-12-17, Quest sideload) — see [VPX Standalone](VPX%20Standalone.md) ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md), upstream 2026-11-27)

## See Also
- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — project page, incl. the chronological late-2026 change log
- [VPX VR Setup](VPX%20VR%20Setup.md) · [VPX Frontend](VPX%20Frontend.md) · [VPX Latency](VPX%20Latency.md) · [VPX Lights and Rendering](VPX%20Lights%20and%20Rendering.md)
- [VPX Plunger Input](VPX%20Plunger%20Input.md) · [VPX Accelerometer Input](VPX%20Accelerometer%20Input.md) · [VPX File Layout](VPX%20File%20Layout.md) · [VPX Standalone](VPX%20Standalone.md) · [VPX Nixie Plugin](VPX%20Nixie%20Plugin.md)
- [VPX Scripting](VPX%20Scripting.md) — 10.9 scripting/API changes
- [VPX 10.8 to 10.9 Migration](VPX%2010.8%20to%2010.9%20Migration.md) — practical 10.8 → 10.9 transition steps (secondary source)
- [VPX Quest Setup](VPX%20Quest%20Setup.md) — Native Meta Quest (Quest 3): sideload, table transfer, controller/haptics, passthrough
