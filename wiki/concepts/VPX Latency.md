# VPX Latency

Latency in [Visual Pinball X](../projects/Visual%20Pinball%20X.md) is the delay between a physical action (button press, nudge) and its visible result on screen. Minimizing it is critical for a responsive pinball experience, especially in [pincab setups](Pincab%20Setup.md).

![VPX input-to-frame latency timeline](../assets/VPX%20Latency%20Timeline.svg)

*The latency chain from input to on-screen result* ([raw/VPX/repo/docs/img/Latency.svg](https://github.com/vpinball/vpinball/blob/master/docs/img/Latency.svg))

## Three Types of Latency

### 1. Input Latency
Time from physical stimulus to VPX processing. Target: **<1ms**. VPX polls input continuously. As of upstream 2026-12-01, the Windows build reads the keyboard through **raw input** (lower latency); the **'Raw Keyboard Input'** setting turns it back off if key-remapping tools (e.g. AutoHotkey) or external frontends misbehave (upstream 2026-12-08) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)). Observation (upstream 2026-12-19): the raw-keyboard line no longer appears in the 10.9.0 changelog's input list — no upstream doc retracts the feature itself.

### 2. Physics/Emulation Latency
Time from input event to emulation awareness. Typically **~0.5ms** for WPC machines. Optimized with FastFlips (see below).

### 3. Visual Latency
Time from game state change to display. Typically **7–10ms** on optimized hardware. Most complex to minimize.

## Latency Chain (Button Press → Flipper Movement)

1. Physical button press → mechanical contact
2. USB transmission via pinball input device
3. Windows input API processing
4. VPX reads input, notifies table script
5. Script updates switch state for PinMAME
6. PinMAME emulates CPU, toggles virtual solenoid
7. VPX syncs with PinMAME, script notifies physics engine
8. Physics engine moves flipper
9. Renderer draws new frame
10. Display presents frame

## FastFlips Optimization

Skips the standard solenoid emulation chain: applies flipper changes immediately rather than waiting for the PinMAME CPU emulation cycle. Crucial for DX9/OpenGL where input is sampled at framerate (~16.6ms at 60Hz). Reduces latency below the standard 0.5ms physics loop.

## Optimization Strategies

- **Use BGFX build** — Multithreaded engine decouples rendering from gameplay
- **Fullscreen or fullscreen window** — Avoids desktop composition overhead. The community wiki's current tip: setting `Playfield Display Settings` → `Display Mode` to **Borderless Fullscreen** (the default) has **less latency than Windowed** — a contributor's real-world cabinet measurements showed substantial reductions in flipper latency ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md](https://github.com/dekay/vpinball-wiki/wiki/Troubleshooting,-Table-Fixes-&-Performance-Optimizations), added upstream 2026-12-16) — secondary-source tip
- **Check display mode via PresentMon** — Aim for "Hardware: Independent Flip"
- **Disable post-processing** — Reduces render time
- **Disable V-Sync** if possible — Removes frame-sync wait
- **TV/Monitor "Game Mode"** — Reduces display processing
- **Nvidia driver: 'Monitor Technology' = Fixed Refresh** — if the ball stutters during gameplay on Windows with an Nvidia GPU, the community wiki recommends setting the driver's **Monitor Technology** to **Fixed Refresh** (not "G-SYNC compatible"); Vertical sync set to On also seems to help, but the driver setting is the key one ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md](https://github.com/dekay/vpinball-wiki/wiki/Troubleshooting,-Table-Fixes-&-Performance-Optimizations), added upstream 2026-12-14, restructured into the top-level **"Ball Stutter or Low FPS Issues"** section upstream 2026-12-15) — secondary-source tip
  - The same upstream restructure added a per-platform **recommended settings table** (secondary, starting points only): Windows 11 + Nvidia single screen → default backend (Direct3D 12) + Frame Pacing + 1 prerendered frame; Windows + Nvidia **multi-screen with G-Sync/G-SYNC Compatible** → **Direct3D 11 or Vulkan** instead (D3D12 can drop to ~60 fps in this setup); Windows 10 multi-screen with mixed refresh rates may be capped at the slower screen's rate; Linux + Nvidia proprietary driver → Vulkan + 1 prerendered frame; the Mesa row links to Linux.md §Setting Up Frame Pacing for the additional setup required for smooth play; macOS → Metal (default) + 1 prerendered frame, and as of upstream 2026-12-17 "some people have issues with playfields locked to 60 fps with multiple screens — issue under investigation" — see also the Mesa caveat in [VPX Standalone](VPX%20Standalone.md) §Desktop / Linux Windowing. (Observation, upstream 2026-12-16: the table no longer carries the "120 fps on 3 screens tested on VPinOS" note the 2026-12-15 revision had on the Linux/Nvidia row. Observation, upstream 2026-12-17: the table listed **two** Mesa rows — the original "AMD / Intel (Mesa)" row plus a second "AMD / Intel / **NVK** (Mesa)" row carrying only the link. Upstream 2026-12-20 the two Mesa rows were merged back into a single "AMD / Intel / NVK (Mesa)" row, and the table gained a **Playfield Display Mode column set to Borderless Fullscreen on every row**; the section's work-in-progress callout was removed and the maintainer's `Test.md` scratch-draft content moved into the live page.)
  - The macOS row's table caveat (60 fps lock with multiple screens, under investigation) is complemented by the section's macOS notes (upstream 2026-12-20, secondary): current builds make **only the playfield wait** for its screen — backglass and Score View windows no longer hold it back — and a steady **120 fps was tested with two 60 Hz screens** using Metal + Frame Pacing
  - The section also notes (upstream 2026-12-17, secondary): at the time of writing VPinball **does not support rendering ancillary windows on a second GPU** ([vpinball issue #4727](https://github.com/vpinball/vpinball/issues/4727)) — relevant for multi-screen [pincab setups](Pincab%20Setup.md) spreading windows across GPUs; and **check the GPU driver sync settings**: VPX should be in charge of syncing — in the Nvidia app/Control Panel `Vertical Sync` should be **"Use the 3D application setting"** (the default); if it is forced off, Frame Pacing cannot hold the playfield to the refresh rate (one cabinet ran to 350 fps on a 120 Hz screen) ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md](https://github.com/dekay/vpinball-wiki/wiki/Troubleshooting,-Table-Fixes-&-Performance-Optimizations)) — secondary-source tips
- **Third-party frame limiters: RTSS halves the rate when an ancillary window updates** (upstream 2026-12-20, secondary) — **RivaTuner Statistics Server**'s global *Framerate limit* counts VPX presents **per window**: with the playfield and a Score View/backglass both updating, a limit set to the refresh rate (~120) is shared between the two windows — 60 fps each (the menu keeps the full rate because only the playfield draws). Fix: set RTSS's limit to **0** (VPX already limits itself to the display's refresh rate) or use a VPX profile with no limit; the NVIDIA app's driver-level **Max Frame Rate** does not cause the problem
- **Direct3D 12 + G-Sync + a second screen: stall to ~58–75 fps** (upstream 2026-12-20 write-up, secondary — detail behind the recommended table's Nvidia multi-screen row) — with G-Sync active on the playfield and a Score View updating at ~60 Hz, the Nvidia driver keeps switching the playfield in and out of G-Sync and each switch stalls presentation; a clue is that opening the in-game Displays settings page makes the rate jump back up. Any one of: **Direct3D 11 or Vulkan** (~174–180 fps tested, no driver changes), **G-SYNC off** for the display (169–180 fps tested), or **Monitor Technology = Fixed Refresh** (fixed [vpinball issue #4227](https://github.com/vpinball/vpinball/issues/4227), a 75 Hz FreeSync playfield stuck at 60). ⚠️ Caveat (one system): turning G-Sync off **only for VPX** (per-program, global left on) caused flickering and a ~1-second black blink when switching between table and frontend — prefer the backend switch in that case
- **Frame-rate display** — `[Player]` `ShowFPS`: `1` = frame rate on the playfield, `2` = full performance overlay, `0` = off (secondary, upstream 2026-12-20 quick-troubleshooting list)
- **Ball latency compensation** — balls are rendered at their **predicted** position (where they will be when the image is displayed, not where they are when the frame is prepared). As of the 10.9.0 docs this is **automatic, with no setting**, based on the predicted display time ([raw/VPX/repo/docs/Latency.md](https://github.com/vpinball/vpinball/blob/master/docs/Latency.md), updated upstream 2026-11-27)
  - ⚠️ CONFLICT (secondary source): VisualLatencyCorrection "Setting this value to `0` disables this correction, while `1` (the default) derives an appropriate value from the target FPS rate" — the archived page is internally inconsistent (it also says "Set to -1 (auto)")
    ([raw/VPX/repo/docs/Latency.md](https://github.com/vpinball/vpinball/blob/master/docs/Latency.md) said "-1 (auto) or your measured ms" until 2026-11-27; the archived ini doc ([raw/ExternalWikis/dekay-vpinball-wiki/repo/VPinball-Ini.md](https://github.com/dekay/vpinball-wiki/wiki/VPinball-Ini), **ARCHIVED in-source**) describes a pre-10.9 setting surface) — Primary (current): the correction is automatic and no longer user-set. Version drift; historic snapshots only
- **Synchronization / Max. Prerendered Frames** — the current settings pair: 'Frame Pacing' with **1** prerendered frame favors lowest latency, 'Frame Pacing'/'Vertical Sync'/'Adaptive Sync' with up to **3** prerendered frames favor stable framerate (range 1-3, default 1; not supported by OpenGL; BGFX uses 'Vertical Sync' instead of 'Adaptive Sync', and neither setting applies in VR) ([raw/VPX/repo/docs/Latency.md](https://github.com/vpinball/vpinball/blob/master/docs/Latency.md))
  - ⚠️ Linux exception (secondary source): on Wayland with **Mesa** GPUs (AMD/Intel — not Nvidia proprietary), Frame Pacing needs **2** prerendered frames or VPX can run stuck at half the monitor's refresh rate, on VPX builds from Dec 2026 or later (older builds: use Vertical Sync); the compositor must be configured too — full procedure in [VPX Standalone](VPX%20Standalone.md) §Desktop / Linux Windowing ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md](https://github.com/dekay/vpinball-wiki/wiki/Troubleshooting,-Table-Fixes-&-Performance-Optimizations) and [raw/ExternalWikis/dekay-vpinball-wiki/repo/Linux.md](https://github.com/dekay/vpinball-wiki/wiki/Linux), added upstream 2026-12-14/15)
  - Mechanism and per-value guidance (upstream 2026-12-20 write-up, secondary): **1** prerendered frame is the lowest-latency setting (Windows, macOS, proprietary Nvidia/AMD drivers on Linux); **2** buffers one frame of slack — costing up to one refresh of latency (8.3 ms at 120 Hz) — which Mesa Wayland needs because Mesa only reports a frame as shown after the compositor's page flip, so with 1 frame there is no slack and one late frame halves the rate (Nvidia proprietary is unaffected — keep 1); **3** adds another buffer and is rarely useful. On **Hyprland**, commit timing being on can also lock Frame Pacing at exactly half the refresh rate — [VPinOS](https://github.com/vpinos/vpinos) has defaulted `render { commit_timing_enabled = false }` off since vpinos-core 1.1.44; add it to the Hyprland config on other setups if Frame Pacing locks at half rate
- **SyncMode / V-Sync** — this page says "Disable V-Sync if possible"
  - ⚠️ CONFLICT (secondary source): syncmode `0` "leads to input latency, render latency" (frame-pacing regime); the archived doc enumerates "3 - Frame Pacing (default)" and states the **BGFX build "only supports syncmode values of 0 and 1"**
    ([raw/ExternalWikis/dekay-vpinball-wiki/repo/VPinball-Ini.md](https://github.com/dekay/vpinball-wiki/wiki/VPinball-Ini), **ARCHIVED in-source**) — Primary: disable V-Sync for lowest latency. The archived enumeration predates current builds; the BGFX 0/1-only note is worth verifying against current releases

## Ini-Only Tuning Keys

Settings read from `VPinballX.ini` (or a table `.ini`) that have **no UI exposure** — the file that used to document registry keys from the VPX 10.7 era was rewritten as an ini-key list upstream 2026-11-26 ([raw/VPX/repo/docs/RegistryKeys.txt](https://github.com/vpinball/vpinball/blob/master/docs/RegistryKeys.txt)); see [VPX File Layout](VPX%20File%20Layout.md).

| Key | Description |
|-----|-------------|
| `PhysicsMaxLoops` | Default maximum physics iterations per frame for tables that do not define their own ("hacky, should not be used anymore") |
| `MinPhysLoopTime` | Artificially extend the physics loop (microseconds, 900 recommended) to give inputs more read opportunities — **DirectX 9/OpenGL builds only** |
| `Autostart` / `AutostartRetry` / `asenable` | Auto-press Start after table load (delay in 1/100 s, retry delay, and the enable switch) |
| `Mirror` | Mirror the table left/right; nudge inputs follow (not in VR; also enabled by holding both flipper buttons during table start) |

## See Also

- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — The engine with latency settings
- [VPX Plunger Input](VPX%20Plunger%20Input.md) — Plunger-specific latency concerns
- [VPX Accelerometer Input](VPX%20Accelerometer%20Input.md) — Nudge input latency
- [VPX View Setup](VPX%20View%20Setup.md) — Rendering mode affects visual latency
- [VPX VR Setup](VPX%20VR%20Setup.md) — Frame pacing (ASW/Motion Smoothing) in VR
- [VPX Debugging](VPX%20Debugging.md) — Performance levers (textures, PreRenderLimit, AO)
- [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md) — consolidated 10.8/10.9 split
