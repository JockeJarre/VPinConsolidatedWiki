# VPX Lights and Rendering

[Visual Pinball X](../projects/Visual%20Pinball%20X.md) uses a sophisticated lighting system to simulate the illuminated playfield of real pinball machines. Lights interact with balls (reflections, shadows) and support multiple fading models.

![VPX ball shadows](../assets/VPX%20Ball%20Shadows.png)

*Ball shadows cast by playfield lights (VPX 10.8 rendering options)* ([raw/VPX/repo/docs/img/Upgrade10.8-BallShadows.png](https://github.com/vpinball/vpinball/blob/master/docs/img/Upgrade10.8-BallShadows.png))

![VPX reflections](../assets/VPX%20Reflections.png)

*Reflections rendering option* ([raw/VPX/repo/docs/img/Upgrade10.8-ReflectionsOption.png](https://github.com/vpinball/vpinball/blob/master/docs/img/Upgrade10.8-ReflectionsOption.png))

## Lightmaps

VPX renders lights as flat surfaces:

- **Classic lights**: Opaque surfaces that represent playfield inserts
- **Halo lights**: Transparent additive surfaces for glow effects
- **Custom lightmaps**: Flasher or Primitive objects with a `lightmap` property pointing to a Light element

## Light Fading Modes

### None (LED)
Instantaneous on/off — simulates modern LED inserts. Shown as **'LED (None)'** in the Windows editor; the doc lists the three fading behaviors as incandescent, 'None' (LED), and linear ([raw/VPX/repo/docs/Lights.md](https://github.com/vpinball/vpinball/blob/master/docs/Lights.md))

### Linear
Simple interpolation between on and off states.

### Incandescent (10.8+)
Physical model simulating filament temperature:
- Full brightness corresponds to **2700K** color temperature
- Filament cools gradually when turned off, producing a warm red glow
- Temperature readable via `FilamentTemperature` [script property](VPX%20Scripting.md)
- Most authentic for classic machines with incandescent bulbs

## Shadows

Dynamic **raytraced shadows** only exist between balls and lightmaps (light objects, or flashers/primitives used as the lightmap), computed by raytracing between the ball and the light source as defined in the editor (the defined surface offset by its z property) ([raw/VPX/repo/docs/Lights.md](https://github.com/vpinball/vpinball/blob/master/docs/Lights.md)):
- Shadow softness depends on ball-to-bulb distance, the ball radius, and the **radius of the light emitting surface**, set per light with **'Light Radius'** (10.9.0+, upstream 2026-12-07; also used for the size of the light spot reflected on the balls — see below). It defaults to **0.45 × the bulb mesh size** for bulbs and to **10 VP units** for other lights, and follows these settings until it is changed ([raw/VPX/repo/docs/Lights.md](https://github.com/vpinball/vpinball/blob/master/docs/Lights.md)). The doc formerly fixed the bulb radius at 0.1 inches
- Enabled per light with **'Raytraced Ball Shadows'** (script: `Shadows` property, 0=off, 1=raytraced)
- Added in VPX 10.8
- **Pre-10.8 tables**: the 'Ball Shadows heuristic for pre-10.8 tables' setting (`Player.LegacyTableBallShadows`, **default off**, for compatibility) enables shadows automatically on selected lights, since native ball shadows on certain bulb lights were only introduced with 10.8 ([raw/VPX/repo/docs/Lights.md](https://github.com/vpinball/vpinball/blob/master/docs/Lights.md), upstream 2026-11-20)

### Light Radius (10.9.0, upstream 2026-12-07)

Lights have a per-light **'Light Radius'** property — the radius of the light emitting surface — which defines **both** the size of the light spot reflected on the balls and the softness of the raytraced ball shadows. Used to be fixed (reflections per bulb size, shadows at a fixed 5 VP units), so existing tables change slightly ([raw/VPX/repo/docs/Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md), [raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)):

- Tables saved before the property existed get the value their ball reflections used (**0.45 × bulb mesh size** for bulbs, **10 VP units** for other lights), so their **reflections are unchanged**
- Their raytraced ball shadows used a fixed radius of **5 VP units** and now use the light radius too, so they change: **softer for inserts** (twice the previous radius) and **for bulbs larger than about 11 units, sharper**; smaller bulbs get sharper shadows
- Setting a light's radius to **5** gives its previous shadows back, with a different reflected spot size ([raw/VPX/repo/docs/Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md), §Light radius)

## Reflections

### Ball Reflections
Since 10.9.0 the balls themselves are **analytically raytraced per pixel** (exact silhouette and shading, no mesh facets), with a raytraced true motion blur in BGFX (not in VR / headtracking), and they reflect nearby lights according to bulb size and distance ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)).

Direct rendering of lights on ball surfaces. Controlled per-light:
- `ShowReflectionOnBall` property
- Lights set to "None" fading can still have reflections enabled separately

### Glossy / Environment Reflections (10.9.0)

- Glossy materials blur the environment reflection correctly across the whole roughness range (blending into the diffuse lighting for the roughest ones); the diffuse environment pre-computation is exact, so bright HDR suns no longer cause artifacts and tables load faster ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-12-03)
- The environment edge term (rim) of glossy materials follows the **masking/shadowing of a rough surface (GGX/Smith)** — the same model is used for the point-light rims: rough materials (e.g. rubbers) get only a faint rim, smooth ones a strong one ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-12-03)
- Balls reflect lights according to bulb size and distance, picking the brightest nearby lights (lights that are off are ignored) and no longer doubling inserts already reflected from the playfield ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- The **size of the reflected light spot** is set per light by its **'Light Radius'** (upstream 2026-12-07) — see §Shadows above

### Reflection Probes (10.8+)
New system for scalable, VR-compatible reflections:
- Handle actual playfield geometry
- Replace older sphere mapping (equirectangular mapping for VR compatibility)
- View-dependent rendering for correct perspective

## Transparent Parts and Draw Order (10.9.0 BGFX)

- **Screen-space refractions** (e.g. clear ramps) show **all the parts behind them** (as intended); previously this depended on the implicit order in the table. Transparent parts in front of them (e.g. flasher glows) are drawn **over** them, and **desktop backdrop displays** (DMD/display flashers, textboxes) are always drawn on top of the scene ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-12-07)

## Display Brightness Calibration and Tonemapping (10.9.0)

Flagged upstream as **"CHANGED SINCE THE 10.9.0 BETAS — may need attention when updating"** (upstream 2026-12-16; [raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)):

- **DMD and segment display brightness is now physically calibrated** like the rest of the scene (**1.0 = SDR white, about 200 nits**), derived from display datasheets: plasma DMD 50 fL (170 cd/m²), LED DMD 100 fL, plasma digits 100 fL at 1/16 and 210 fL at 1/7 multiplexing. The brightness is the luminance of a lit dot or segment **whatever its color** (profile tint × part color), so colored displays (like an orange neon one) are no longer darker than white ones
- New defaults as a result: DMD **'Dot Brightness' 0.85** for the plasma profiles (Legacy, Neon Plasma, Generic Plasma) — the 2026-12-16 wave set this to 1, revised to 0.85 the next day — and **2** for the LED ones (was 25); segment **'Brightness' 2.5** (was 5 — a compromise between alphanumeric and numeric displays, and an estimate for VFD and LED); DMD **'Unlit Dot Tint'** — the wave's single value **0x303030** was revised upstream 2026-12-20 into per-profile-family defaults: **0x2E2E2E for the plasma profiles** (0x404040 before the wave), matching the 30:1 lit/unlit contrast of plasma DMDs, and **0x141414 for the LED profiles** (less room light reflected by their black board and mask) — see [DMD](DMD.md) §Display Profiles
- **Colorized (RGB) DMD frames are authored for SDR** and are not compensated: their white sits at the brightness level (SDR white at 1)
- **Values set during the 10.9.0 betas are kept** and may now look far too bright: reset them (empty value in `VPinballX.ini` or the table `.ini`), or scale them down (DMD values by ~1/25, segment values by ~1/2)
- **The Reinhard tonemapping curve is gone for displays** on the desktop backdrop, in an embedded window or in their own window (backglass, score view, topper) — it compressed DMD shades and segment levels towards white and shifted colored displays towards yellow. All mappings now **keep the hue**: CRT, LCD and video displays are shown as authored, only clipping what exceeds white (or the HDR display peak)
- Refinements the next day (upstream 2026-12-17): DMD (also colorized frames) and segment displays are shown at their level **if the output can show it — otherwise all levels are scaled alike**, keeping the shades apart (the initial wording was "kept mostly linear with the highest levels compressed"); a new **'Color Fade'** profile setting (0–1) sets the rate to **fade towards white** when the output (SDR or HDR) cannot match the maximum brightness — 0 keeps the exact color
- **DMD dots emit the light of the uniform dots** their brightness is calibrated for (the rendered dots are darkened at their border by **'Dot Sharpness'**), and the glow seen through rough glass (**'Diffuse Glow'**) now carries **exactly the light of the dots or segments** — 1 means the glass only spreads it (before, it depended on the dot size and segment shapes; segment glows emitted up to 1.5× the segment light). The DMD Diffuse Glow default is now **1** (was 0.1, about the same) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **HDR reproduction recommendation** (upstream 2026-12-19, changelog NOTE): to get a physically plausible/correct reproduction of DMDs or segments, use an **HDR display** (with large headroom), leave **all profile values at their default** and enable **'HDR Ancillary Windows'** (see §HDR Display Output below); the same day the block heading was reworded from "CHANGED SINCE THE 10.9.0 BETAS" to "CHANGED SINCE 10.9.0 BETA1/2"

## HDR Display Output (10.9.0)

Wide Color Gamut output ("HDR display" support) — **BGFX only: DirectX 11/12 and Vulkan on Windows, Vulkan on Linux/Wayland, Metal on macOS** (platform-scope wording updated upstream 2026-12-16; formerly "BGFX using DirectX output only") ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)):

- An additional video preference option **ignores all tonemappers** to fully exploit the high dynamic range (tonemapping disabled by default, which is recommended), plus a **global exposure scale multiplier** to adapt to the display's capabilities; on HDR displays the **bloom postprocessing is disabled** as it is not needed anymore. Windows 11 together with the MS HDR calibration tool is recommended for best results with the optimal range
- **Live tracking** (rework upstream 2026-12-05): the SDR white level and HDR headroom of the display are followed **while playing**, whenever the OS reports them (Windows display configuration changes, Wayland compositor settings, window moved to another display); switching HDR on/off in the OS requires a player restart
- **macOS** (upstream 2026-12-05): the **current EDR headroom** is used — it follows the display brightness rather than the maximum potential one — and HDR output places the SDR white at **100 nits** (Apple's reference white for PQ content)
- **'HDR Output Format'** (applied on player restart; promoted out of the experimental list upstream 2026-12-08): HDR10 output **falls back to scRGB** (16 bit floating point, linear) when HDR10 is not offered — the default; the former 'HDR10 only' mode was removed — or scRGB output is preferred with HDR10 as fallback. scRGB is the native format of the Windows desktop compositor and of macOS EDR, and some drivers offer it without HDR10; it **may** come at slightly lower performance in exchange for **higher fidelity and a better-looking liveUI** ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **'HDR Highlight Mapping'** (moved out of the experimental list upstream 2026-12-08; listed as live-changeable in the 2026-12-05 wording): an ITU-R **BT.2390**-based curve per color component or hue-preserving, or a custom spline (default) — all aim to be as linear as feasible and leave clipping to the display, since the reported HDR display nit peak may be wrong
- **Experimental / WIP options** (off by default, applied on player restart unless noted; upstream 2026-12-05):
  - **'Color Managed SDR Output'** (macOS only): tags SDR output explicitly as sRGB so macOS adapts its colors to wide gamut displays
  - **'HDR Ancillary Windows'**: optionally outputs the backglass, score view and topper windows in the same playfield HDR format when they are on an HDR-mode display, with their content placed at the display SDR white level (DMD and segment displays use the HDR headroom above it — upstream 2026-12-16)

## Script Properties

| Property | Description |
|----------|-------------|
| `State` | 0=off, 1=on, 2=blinking |
| `Color` | Light color |
| `Intensity` | Brightness level |
| `IntensityScale` | Brightness multiplier |
| `Fader` | None, Linear, or Incandescent |
| `BlinkPattern` | Blink sequence string |
| `Shadows` | 0=off, 1=raytraced |
| `FilamentTemperature` | Current filament temp (read-only, incandescent mode) |
| `ShowReflectionOnBall` | Enable ball reflection |

## Table-Level Lighting Properties

| Property | Description |
|----------|-------------|
| `LightAmbient` | Global ambient light color |
| `Light0Emission` | Primary directional light |
| `LightEmissionScale` | Light intensity multiplier |
| `AOScale` | Ambient occlusion strength |
| `BloomStrength` | Post-process bloom intensity |

## See Also

- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — The rendering engine
- [VPX Scripting](VPX%20Scripting.md) — Script access to light properties
- [VPX Stereo 3D](VPX%20Stereo%203D.md) — 3D rendering interacts with lighting
- [VPX View Setup](VPX%20View%20Setup.md) — Camera affects light appearance
- [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md) — consolidated 10.8/10.9 split
