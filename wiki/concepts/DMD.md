# DMD

DMD (Dot Matrix Display) is the digital alphanumeric/dot-matrix display found on modern pinball machines (post-1990). In virtual pinball, the DMD is rendered as a separate window or embedded within the [backglass](Backglass.md).

## Physical DMDs

Real pinball machines from the early 1990s onward replaced mechanical score reels with dot-matrix displays showing scores, animations, and game information, typically at 128×32 pixels.

- ⚠️ CONFLICT (secondary source): "Later machines adopted Dot Matrix Displays (DMDs) **built from grids of individual LEDs**"
  ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Backglasses,-Alphanumeric,-and-Dot-Matrix-Displays.md](https://github.com/dekay/vpinball-wiki/wiki/Backglasses,-Alphanumeric,-and-Dot-Matrix-Displays) §Display Types) — Primary: "dot-matrix **plasma** displays" (wording of this page's opening history, from community-era framing). Real machines used plasma panels (WMS), and many reproductions are LED grids — the rendering styles below cover both

Common resolutions (shared with [VPX Nixie Plugin](VPX%20Nixie%20Plugin.md) presets): usual DMD 128×32 (4:1), hi-res 256×64, wide 128×16 (8:1), Sega 192×64 (3:1).

The **DMDUtil plugin** in the 10.9 line renders to physical DMDs (ZeDMD, …) and additionally supports **dumping the DMD frames to a folder for debugging** — the original frames, a luminance version, or the frames as sent to the devices (upstream 2026-12-12; [raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)).

## Display Profiles

VPinball renders **8 alphanumeric display profiles** and **7 DMD display profiles**, selected via F12 LiveUI → `Alpha/DMD Profile Settings` ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Backglasses,-Alphanumeric,-and-Dot-Matrix-Displays.md](https://github.com/dekay/vpinball-wiki/wiki/Backglasses,-Alphanumeric,-and-Dot-Matrix-Displays) §Display Profiles):

| Index | Alpha profile | Index | DMD profile |
|:-----:|---------------|:-----:|-------------|
| 0 | Alpha: Neon Plasma | 0 | DMD: Legacy VPX |
| 1 | Alpha: Blue VFD | 1 | DMD: Neon Plasma |
| 2 | Alpha: Green VFD | 2 | DMD: Red LED |
| 3 | Alpha: Red LED | 3 | DMD: Green LED |
| 4 | Alpha: Green LED | 4 | DMD: Yellow LED |
| 5 | Alpha: Yellow LED | 5 | DMD: Generic Plasma |
| 6 | Alpha: Generic Plasma | 6 | DMD: Generic LED |
| 7 | Alpha: Generic LED | | |

The ini names are `ProfileX` in the `[Alpha]` / `[DMD]` sections of `VPinballX.ini`. VPX renders **unlit** segments/dots grey by default (hardware-accurate); for more "pop", set the unlit color to black per profile — LiveUI RGB sliders, or in the ini: `[Alpha] ProfileXUnlit=0` and `[DMD] ProfileXUnlitDotColor=0`.

Since 10.9.0 the DMD and segment display brightness is **physically calibrated** (1.0 = SDR white, ~200 nits, from display datasheets): new **'Dot Brightness'** defaults are 0.85 for the plasma profiles (revised from the wave's initial 1 on 2026-12-17) and 2 for the LED ones (was 25), the **'Unlit Dot Tint'** defaults are **0x2E2E2E for the plasma profiles** (revised upstream 2026-12-20 from the wave's 0x303030; 0x404040 before the wave) and **0x141414 for the LED profiles** (less room light reflected by their black board and mask), and brightness is the luminance of a lit dot whatever its color. Values set during the 10.9.0 betas are kept and may need resetting or scaling — full details on [VPX Lights and Rendering](VPX%20Lights%20and%20Rendering.md) §Display Brightness Calibration and Tonemapping ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-12-16).

## Virtual DMD Implementations

The DMD rendering-pipeline diagram lives on the [FlexDMD](../projects/FlexDMD.md) page.

### B2S-DMD
[B2S Backglass Server](../projects/B2S%20Backglass%20Server.md) provides a dedicated DMD window that can be positioned and resized independently. It displays DMD content from:
- **Freezy DMD extensions** (2.0+) — Improved 64-bit support, colorization
- **PinUp Player** — Media-driven DMD display
- **FlexDMD** (v1.9+) — Flexible DMD rendering

The B2S-DMD position is configured per-table via `tablename.res` files or globally in `ScreenRes.txt`. See [Screen Configuration](Screen%20Configuration.md).

### VPX 10.9 B2S Plugin DMD (in-player)

In the 10.9 line the **B2S plugin inside VPX** renders the DMD (and FlexDMD/UltraDMD content), so the DMD is no longer a separate window that has to be dragged, stretched and saved — it is drawn on the already-defined Backglass or Score view display. The cost is a **per-table** setup: B2S plugin settings → **Edit B2S** → **Add DMD** (pick Backglass for 2-screen/FullDMD setups, Scoreview for most 3-screen cabinets) → **Automatically Position**, then fine-tune location/size with live preview and save. Automatic positioning keys on **pure black** pixels, so a backglass with artwork in or around the DMD frame (not using true black) needs manual placement. Rendering defaults to brighter dots with a soft glow plus realistically rendered unlit dots, with a suite of options and template support ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install), 2026-12-05; B2S plugin enabled by default per [raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)) — step-by-step context on [VPX 10.8 to 10.9 Migration](VPX%2010.8%20to%2010.9%20Migration.md). The UltraDMD-style options (full color, text color, size/position overrides) moved into the in-game UI **'Table Options'** page with `UltraDMD_Options.vbs` 1.1 (upstream 2026-12-07) — see [VPX Scripting](VPX%20Scripting.md) §System Script Updates ([raw/VPX/repo/docs/Changelog_Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog_Scripts.txt)).

### VPX Live DMD
[Visual Pinball X](../projects/Visual%20Pinball%20X.md) supports rendering DMD content directly via [scripting](VPX%20Scripting.md):
- `DMDWidth` / `DMDHeight` — Set DMD dimensions
- `DMDPixels` — Byte array (0–100 intensity) for monochrome
- `DMDColoredPixels` — RGB array for full color
- Flasher objects with `DMD` flag enable per-flasher DMD rendering (10.8+)

### SharedMemory DMD
External DMD applications can read/write VPX state via the SharedMemory API. Reserved client IDs include `UDMD` (UltraDMD) and `XDMD`.

## Configuration

In B2S Server, DMD visibility is controlled per-ROM in `B2STableSettings.xml`:
- `HideB2SDMD` — Hide the B2S-DMD window
- `HideDMD` — Hide the standard DMD window

The grill area automatically hides if DMD X/Y position is 0/0.

## Window Punch

[B2SWindowPunch](../projects/B2S%20Backglass%20Server.md) creates transparent holes in overlapping windows so the DMD shows through from behind. Works with Freezy DMD and PinUp Player by default.

## See Also

- [Backglass](Backglass.md) — The backglass panel that often contains the DMD area
- [Screen Configuration](Screen%20Configuration.md) — DMD positioning on monitors
- [B2S Backglass Server](../projects/B2S%20Backglass%20Server.md) — Hosts the B2S-DMD window
- [DMD Extensions](../projects/DMD%20Extensions.md) — DmdDevice.dll: routes DMD frames to real and virtual displays
- [FlexDMD](../projects/FlexDMD.md) — In-process COM DMD renderer; uses DmdDevice.dll for output
- [VPX Scripting](VPX%20Scripting.md) — Script-driven DMD rendering
- [VPX Nixie Plugin](VPX%20Nixie%20Plugin.md) — Table-script-free DMD window with style presets
- [VPX 10.8 to 10.9 Migration](VPX%2010.8%20to%2010.9%20Migration.md) — per-table B2S-plugin DMD setup when moving off the standalone B2S Server
- [Altcolor](Altcolor.md) — Colorizing the DMD content (PAL/VNI/PAC/Serum)
- [Unofficial Visual Pinball Wiki](../sources/Unofficial%20Visual%20Pinball%20Wiki.md) — source collection (secondary)


