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
- Shadow softness depends on ball-to-bulb distance and radii (bulb radius 0.1 inches)
- Enabled per light with **'Raytraced Ball Shadows'** (script: `Shadows` property, 0=off, 1=raytraced)
- Added in VPX 10.8
- **Pre-10.8 tables**: the 'Ball Shadows heuristic for pre-10.8 tables' setting (`Player.LegacyTableBallShadows`, **default off**, for compatibility) enables shadows automatically on selected lights, since native ball shadows on certain bulb lights were only introduced with 10.8 ([raw/VPX/repo/docs/Lights.md](https://github.com/vpinball/vpinball/blob/master/docs/Lights.md), upstream 2026-11-20)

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

### Reflection Probes (10.8+)
New system for scalable, VR-compatible reflections:
- Handle actual playfield geometry
- Replace older sphere mapping (equirectangular mapping for VR compatibility)
- View-dependent rendering for correct perspective

## HDR Display Output (10.9.0)

Wide Color Gamut output ("HDR display" support), BGFX ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)):

- An additional video preference option **ignores all tonemappers** to fully exploit the high dynamic range (tonemapping disabled by default, which is recommended), plus a **global exposure scale multiplier** to adapt to the display's capabilities; on HDR displays the **bloom postprocessing is disabled** as it is not needed anymore. Windows 11 together with the MS HDR calibration tool is recommended for best results with the optimal range
- **Live tracking** (rework upstream 2026-12-05): the SDR white level and HDR headroom of the display are followed **while playing**, whenever the OS reports them (Windows display configuration changes, Wayland compositor settings, window moved to another display); switching HDR on/off in the OS requires a player restart
- **macOS** (upstream 2026-12-05): the **current EDR headroom** is used — it follows the display brightness rather than the maximum potential one — and HDR10 output places the SDR white at **100 nits** (Apple's reference white for PQ content)
- **Experimental / WIP options** (off by default, applied on player restart unless noted; upstream 2026-12-05):
  - **'HDR Output Format'**: prefer scRGB (16 bit floating point, linear) output with HDR10 as fallback, or HDR10 with scRGB as fallback, instead of HDR10 only (default) — scRGB is the native format of the Windows desktop compositor and of macOS EDR, and some drivers offer it without HDR10; scRGB runs at **slightly lower performance** in exchange for **higher fidelity and a better-looking liveUI** ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-12-06)
  - **'Color Managed SDR Output'** (macOS only): tags SDR output explicitly as sRGB so macOS adapts its colors to wide gamut displays
  - **'HDR Highlight Mapping'** (changeable **live**): ITU-R **BT.2390**-based curve or a custom spline (default) — both aim to be as linear as possible and leave clipping to the display, since the reported HDR display nit peak may be wrong
  - **'HDR Ancillary Windows'**: optionally outputs the backglass, score view and topper windows in the same playfield HDR format when they are on an HDR-mode display, with their content placed at the display SDR white level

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
