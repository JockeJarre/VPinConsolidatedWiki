# VPX Stereo 3D

[Visual Pinball X](../projects/Visual%20Pinball%20X.md) supports stereoscopic 3D rendering for VR headsets, 3D TVs, and anaglyph glasses. **One image per eye is rendered** ("real stereo"); the depth-derived "fake stereo" mode has been removed, and stereo is not supported by the legacy DirectX 9 flavor ([raw/VPX/repo/docs/Stereo.md](https://github.com/vpinball/vpinball/blob/master/docs/Stereo.md), updated upstream 2026-11-26).

## Output Modes

- **VR Headsets** — via OpenXR (BGFX build)
  - ⚠️ CONFLICT (secondary source): "only the Windows version of VPinball supports VR… work is currently underway to port VPinball to the cross-platform OpenXR API"
    ([raw/ExternalWikis/dekay-vpinball-wiki/repo/VR.md](https://github.com/dekay/vpinball-wiki/wiki/VR), 2025 snapshot) — Primary: OpenXR VR ships in the BGFX build ([raw/VPX docs](https://github.com/vpinball/vpinball/tree/master/docs))
- **3D TVs** — passive or active glasses
- **Anaglyph glasses** — red/cyan or other filter combinations on standard monitors

For operational VR configuration (per-table VR rooms, OpenComposite, Asynchronous Spacewarp) see [VPX VR Setup](VPX%20VR%20Setup.md).

## Rendering Mode

One complete image is rendered per eye (correct occlusion), in the BGFX and OpenGL builds. Select it with **'Stereo rendering'** (`Player.Stereo3D`) in the in-game UI (`F12` > **Stereo Settings**); while playing, `F10` (the 'Select Stereo Mode' input action) toggles stereo rendering on and off — in VR the same action cycles the desktop display mode ([raw/VPX/repo/docs/Stereo.md](https://github.com/vpinball/vpinball/blob/master/docs/Stereo.md), [raw/VPX/repo/docs/Hotkeys.txt](https://github.com/vpinball/vpinball/blob/master/docs/Hotkeys.txt)).

## Anaglyph Filters

| Filter | Ghosting | Retinal Rivalry | Brightness | Color Quality | Calibration |
|--------|----------|-----------------|------------|---------------|-------------|
| **None** | High | High | Low | Good | No |
| **Dubois** | Low | Moderate | Medium | Bad | No |
| **Deghost** | Low | Moderate | Medium | Medium | No |
| **Luminance** | Very Low | High | Good | Good | **Yes** |

Filters are chosen in the in-game UI (`F12` > **Stereo Settings** > **Anaglyph Filter**, default 'Luminance').

**Dynamic desaturation is a separate setting, not a filter**: 'Anaglyph Dyn. Desat' (0-100%, default 100%) adds dynamic desaturation to the None, Dubois, and Luminance filters (unused with Deghost) to counter **retinal rivalry** — an eye perceiving an object the other eye does not, e.g. a pure red cube vanishing through red/cyan glasses. The filter desaturates the affected area (red cube → brown cube) so both eyes see it ([raw/VPX/repo/docs/Stereo.md](https://github.com/vpinball/vpinball/blob/master/docs/Stereo.md))

| Filter + desaturation | Ghosting | Retinal Rivalry | Brightness | Colors |
|---|---|---|---|---|
| Luminance, Dyn. Desat 0% | Very Low | High | Good | Good |
| Luminance, Dyn. Desat 100% | Very Low | Very Low | Good | Medium |

### Calibration (for the Luminance filter, with or without dynamic desaturation)
Started with **'Calibrate'** in the in-game UI (`F12` > **Stereo Settings**):
1. Close one eye
2. Adjust brightness until both filter channels match luminance (the swap point is where focus naturally jumps from one face to the other)
3. Flipper buttons (default Left/Right Shift, or 'UI: Adjust Decrease/Increase') adjust brightness; magna-save buttons (default Left/Right Ctrl, or 'UI: Navigate Previous/Next') move between the **6** calibration steps

Calibration is used only to identify the glasses' filter pair (red/cyan, green/magenta, amber/blue) for the non-calibrated filters, and to fit the Luminance model to your display, glasses, and eyes. Screen colors flash while the model is fitted.

## Cabinet / 3D TV Notes

- Passive glasses on **rotated TVs** (portrait mode for cabinets) may need rotated polarizing filter sheets
- Active glasses sometimes require this too, depending on manufacturer
- **Verify TV compatibility before purchase** for rotated cabinet use
- See [Pincab Setup](Pincab%20Setup.md) for physical installation details

## Script Properties

| Property | Description |
|----------|-------------|
| `MaxSeparation` | Maximum eye separation |
| `ZPD` | Zero parallax distance (screen plane) |
| `Offset` | Stereo offset adjustment |
| `RenderingMode` | 0=2D, 1=Stereo, 2=VR |

Toggle stereo during play with **F10** ('Select Stereo Mode', remappable in the in-game menu).

## See Also

- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — The rendering engine
- [VPX Frontend](VPX%20Frontend.md) — 'Enter VR' / stereo selection action in the XR frontend
- [VPX View Setup](VPX%20View%20Setup.md) — Camera configuration affects stereo
- [Pincab Setup](Pincab%20Setup.md) — 3D TV in cabinet context
- [VPX Lights and Rendering](VPX%20Lights%20and%20Rendering.md) — Lighting interacts with stereo
- [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md) — consolidated 10.8/10.9 split
