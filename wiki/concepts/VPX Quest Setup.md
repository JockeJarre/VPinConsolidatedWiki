# VPX Quest Setup

Native Visual Pinball on the Meta Quest (Quest 2/3/Pro): a headset-built Android APK of VPX Standalone (BGFX/OpenXR) that plays tables in VR — standing in front of a virtual machine, no PC required. This page consolidates install, table transfer, controls, display and performance specifics for the headset.

## What the Quest Build Is

- The Quest version is **the Android app built for the headset**; tables are played in VR ([raw/VPX/repo/docs/Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md))
- It is a **Standalone** build: no table editor/preferences GUI — see [VPX Standalone](VPX%20Standalone.md)
- Android/Quest APKs come from the project's **GitHub Actions** builds (login required) ([raw/VPX/repo/docs/Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md)); they are beta-only, numbered by revision (e.g. Rev.4711), and not every build works — the OpenGLES backend was broken ~2 weeks between Rev.4315 and Rev.4385 ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Android.md](https://github.com/dekay/vpinball-wiki/wiki/Android))

## Installing (Sideload)

Not on the Meta store — sideload only ([raw/VPX/repo/docs/Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md)):

1. Enable **developer mode** for the headset in the Meta Horizon phone app
2. Plug the headset into the PC; allow **USB debugging** in the headset
3. Install the `quest` APK: `adb install <file>.apk` (or a tool such as SideQuest)

## Adding Tables

The app opens as a flat panel with the phone-style table list. The built-in **web file manager** is the recommended transfer path ([raw/VPX/repo/docs/Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md)):

1. In the app: **Settings (gear) → Web Server → Enabled**; note the address shown (e.g. `http://192.168.1.17:2112`)
2. Open that address in a PC browser on the same Wi-Fi
3. Create a table folder, upload `.vpx` / `.vpz` / `.vpxz` / `.zip` (archives can be **Extract**ed in place)
4. **Refresh Tables**

ROM-based tables need their ROM `.zip` in a `pinmame/roms` folder next to the table.

## Controls

- **Quest controller** uses the standard gamepad map: triggers = flippers, right stick = plunger, `B` start, `Y` coin, left stick = nudge, *Back* = in-game menu ([raw/VPX/repo/docs/Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md))
- **In-game menu** (same as desktop VPX): open with **`X` on a Quest controller** (or tap the top-right corner). Save changes with **Save Globally** or **Save as Table Override**
- **Haptics**: flippers, bumpers and slingshots fire haptic feedback on **Quest controllers**; strength in **Input Settings** ([raw/VPX/repo/docs/Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md))
- Nudging is touch zones or gamepad — headset motion sensors are not used for nudge
- Every button is remappable in **Input Settings**

## Displays & VR

- Tables play in VR with the **2-space model** (Playfield + Room) — see [VPX VR Setup](VPX%20VR%20Setup.md)
- **Table looks like it is missing its backbox/cabinet** → enable **Force VR Rendering Mode** in app settings ([raw/VPX/repo/docs/Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md))
- **Score/DMD is hidden by default**: in-game menu → **Display Settings → ScoreView Display → Enable**, size/position by dragging, save globally. Backglass the same way via **Backglass Display** when a `.directb2s` is present — see [VPX Nixie Plugin](VPX%20Nixie%20Plugin.md)
- **Passthrough/AR**: on headsets with native passthrough (Meta Quest, `XR_FB_passthrough`) VPX's *Color Keyed Passthrough* setting uses the headset's **native passthrough** — no streamer color key needed ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md), upstream 2026-11-29)
- VR is **OpenXR in the BGFX flavor** on the headset (OpenVR was removed in 10.9.0) ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md))

## Performance & Storage

- Graphics backend is selectable (**Vulkan / OpenGLES**); lower **Max Texture Dimensions** on low-RAM devices (out-of-memory protection) ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Android.md](https://github.com/dekay/vpinball-wiki/wiki/Android))
- Android storage quirk: tables belong on **internal memory**; copies on external storage are imported at start and deleted on exit (minutes for large VPZ packs) ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Android.md](https://github.com/dekay/vpinball-wiki/wiki/Android))
- App-data creep is real (fresh install ≈200 MB, >10 GB after cycling 100+ tables): delete + reinstall after major updates — stale ini keys can also crash startup ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Android.md](https://github.com/dekay/vpinball-wiki/wiki/Android))
- ROM audio: the PinMAME `~` volume / `Tab` dip keys are **not** in Standalone; ROM machine volume via coin-door keys (*End*, *8*/*9*), dips as in-game table options ([raw/VPX/repo/docs/Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md))

## Troubleshooting (Quest-relevant)

- **Coin drops but blank table** → missing ROM in `pinmame/roms`
- **Won't take coins** → ROM games may need a first-run reset: quit and restart, or *D-pad left*
- **Quiet table** → ROM volume is in the machine's own menu (coin door: *End*, *8*/*9*)
- **No score/DMD visible** → hidden by default, see §Displays
- Help channel: `#vpx-standalone-mobile` on the Virtual Pinball Chat Discord ([raw/VPX/repo/docs/Mobile.md](https://github.com/vpinball/vpinball/blob/master/docs/Mobile.md))

## See Also
- [VPX Standalone](VPX%20Standalone.md) — the cross-platform build family
- [VPX VR Setup](VPX%20VR%20Setup.md) — OpenXR space model; PC-VR streaming alternatives (Link/OpenComposite, WiVRn, OXRSys)
- [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md) — mobile apps, OpenXR-only VR
- [VPX Nixie Plugin](VPX%20Nixie%20Plugin.md) — score/DMD displays
- [Pinscape Pico](Pinscape%20Pico.md) — Android-on-Quest builds driving VR tables
