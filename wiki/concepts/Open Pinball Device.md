# Open Pinball Device

Open Pinball Device (OPD) is a new USB HID interface specifically designed for pinball cabinet controllers, supported by [Visual Pinball X](../projects/Visual%20Pinball%20X.md). It replaces generic joystick emulation for [pincab](Pincab%20Setup.md) input devices.

## Why OPD?

Traditional pincab controllers emulate joysticks, which causes:
- Confusion with non-pinball games looking for joystick input
- No way for VPX to know the device is actually a pinball controller
- Extra manual configuration required

With OPD, VPX knows the connected device is a pinball controller, reducing configuration and avoiding interference with other applications. This is a direct improvement over older joystick-emulating cabinet controllers such as the KL25Z-based [Pinscape Controller](../projects/Pinscape%20Controller.md).

## Supported Devices

- **Pinscape Pico** (in development as of Sept 2024)
  - ⚠️ CONFLICT (secondary source): dated status note — the Pico's `openpindev` interface in VPX 10.8.1+ was broken on Windows before **2026-07-24** and on Linux/Mac before **2026-11-09**; use a newer build to access it, and prefer `openpindev` (better performance) over `gamepad` (next best) or `xinput` where the build is new enough
    ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Pinscape-KL25Z-and-Pinscape-Pico-Controllers.md](https://github.com/dekay/vpinball-wiki/wiki/Pinscape-KL25Z-and-Pinscape-Pico-Controllers), §Nudge & Plunger Setup, updated 2026-11-11; supersedes the earlier "broken on Linux per vpinball #3303" report) — Primary: OPD is the intended interface (design stands; the secondary report is a dated platform-status note)
- Specification publicly available: [OpenPinballDeviceHID.htm](http://mjrnet.org/pinscape/OpenPinballDevice/OpenPinballDeviceHID.htm)

## Features

### Automatic Default Layout
When VP detects an Open Pinball Device it offers to apply a **default layout**: the pinball buttons, plunger position and speed, and nudge speed X/Y, with each OPD pinball button mapped to the matching VP action. The offer can be disabled with `Input/Device.OpenPinDev.NoAutoLayout` ([raw/VPX/repo/docs/Open Pinball Device User Guide.md](https://github.com/vpinball/vpinball/blob/master/docs/Open%20Pinball%20Device%20User%20Guide.md), updated upstream 2026-11-27)

### Pre-Assigned Buttons
Standard pinball buttons (Start, Left Flipper, Right Flipper, Coin In, etc.) are pre-assigned by that layout — no manual configuration needed.

### Generic Buttons
Buttons **#1 to #32** have no pre-assigned meaning; they appear as **Button #1 … Button #32** of the OpenPinDev device and are mapped in the in-game menu, **Input Settings** > **Action mappings**. They are distinct from joystick buttons with the same number.

- The **buy-in** button lands on the **'Extra Ball / Buy-In'** input action (10.9, upstream 2026-12-23): mapped cabinet buttons — the OPD buy-in button, gamepads — reach the tables' buy-in (`keyFront`) again, as in 10.8; see [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))

### Axis Inputs
Each OPD input is listed by name — **Plunger Position**, **Plunger Speed**, **Nudge X/Y Acceleration**, **Nudge X/Y Speed** (device "OpenPinDev") — and is selected in **Plunger Settings** (plunger sensor page) and **Nudge & Tilt Settings** (nudge sensor page); see [VPX Plunger Input](VPX%20Plunger%20Input.md) and [VPX Accelerometer Input](VPX%20Accelerometer%20Input.md). No need to specify which axis (unlike joystick X/Y/RX/RY selection).

### Platform Availability
- **Not available** in the mobile and web builds — see [VPX Standalone](VPX%20Standalone.md)
- On **Linux and macOS** the device signature string cannot be read, so any HID Pinball Device with the matching report layout is accepted as struct version 1.0

### Multiple Controllers
Only **one** OPD unit is currently supported, and inputs from several units are **not** merged ([raw/VPX/repo/docs/Open Pinball Device User Guide.md](https://github.com/vpinball/vpinball/blob/master/docs/Open%20Pinball%20Device%20User%20Guide.md), rewritten upstream 2026-11-27):

- All units share one VP device id ("OpenPinDev")
- For each axis (plunger, nudge), **the last value that changed wins**, whichever unit sent it
- Buttons are forwarded as press/release events, so a release on one unit releases the action even if the same button is still held on another
- Enable the OPD interface on **one** unit only, or make sure each sensor and button is reported by a single unit (upstream lists per-sensor selection with buttons ORed across units as a TODO)
- Earlier docs described automatic combining (taking a sensor's input from whichever controller reports non-zero, one accelerometer + one plunger assumed per system); that model no longer describes current behavior

### Mixing with Joystick
Each input type is assigned independently, so OPD devices freely mix with traditional joystick-emulating devices — e.g. map the nudge sensor axes to whichever joystick axes another device uses for its accelerometer reports.

## See Also

- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — The engine supporting OPD
- [VPX Plunger Input](VPX%20Plunger%20Input.md) — Plunger via OPD
- [VPX Accelerometer Input](VPX%20Accelerometer%20Input.md) — Nudge via OPD
- [Pincab Setup](Pincab%20Setup.md) — Physical cabinet using OPD controllers


