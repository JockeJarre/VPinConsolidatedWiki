# VPX View Setup

[Visual Pinball X](../projects/Visual%20Pinball%20X.md) offers two camera/projection modes for rendering the playfield, optimized for different display setups.

![VPX view setup window definition](../assets/VPX%20ViewSetup%20Window%20Definition.svg)

*Window definition in the View Setup dialog* ([raw/VPX/repo/docs/img/ViewSetup-WindowDef.svg](https://github.com/vpinball/vpinball/blob/master/docs/img/ViewSetup-WindowDef.svg))

![VPX view setup camera definition](../assets/VPX%20ViewSetup%20Camera%20Definition.svg)

*Camera definition in the View Setup dialog* ([raw/VPX/repo/docs/img/ViewSetup-CameraDef.svg](https://github.com/vpinball/vpinball/blob/master/docs/img/ViewSetup-CameraDef.svg))

## Perspective Camera (Desktop)

Traditional video game camera. Default for desktop computers. Configured via the **View mode** setting ('Legacy' or 'Camera'; 'Legacy' is the old definition, kept for backwards compatibility).

**Parameters** ([raw/VPX/repo/docs/View Setup.md](https://github.com/vpinball/vpinball/blob/master/docs/View%20Setup.md)):
| Parameter | Description |
|-----------|-------------|
| Camera X/Y/Z | View position from playfield bottom center |
| Look At | % of playfield height (0% = lockbar, 100% = back) |
| Field Of View | Vertical field of view, 25-90 degrees |
| Horizontal/Vertical Offset | Lens shift of the projection |
| Table X/Y/Z Scale | Stretch the scene, 50-150% ('Lock XYZ Scale' keeps them equal) |
| Viewport Rotation | Rotate the rendered view (degrees); restricted to **quarter turns (0/90/180/270)** in all view modes — other angles are snapped to the nearest quarter turn (upstream 2026-12-12, [raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)) |

### Avoiding Distortion
To prevent "egg-shaped" ball distortion:
- Start with Inclination ~10, FOV ~10, Layback ~30–40
- Keep X/Y scale similar (avoid >2.3:1 aspect ratio)
- Avoid decorative elements that change the bounding box

## Window Projection (Pincab)

Designed for [pincab setups](Pincab%20Setup.md) where a TV screen sits inside the cabinet. Simulates the player positioned at the side of a real screen. Supports headtracking and [VPX Stereo 3D](VPX%20Stereo%203D.md).

**Global settings** — in the in-game UI (`F12` > **Cabinet Settings**), since they do not change between tables ([raw/VPX/repo/docs/View Setup.md](https://github.com/vpinball/vpinball/blob/master/docs/View%20Setup.md)):
| Parameter | Description |
|-----------|-------------|
| Screen Width/Height | Physical screen dimensions in centimeters (width = longest edge) |
| Screen Inclination | Angle between horizontal and the screen (degrees) |
| Player X/Y/Z | Physical player position relative to screen (also shown in the 'Point Of View' page in Window mode) |
| Cabinet Autofit Mode (`Player.CabinetAutofitMode`) | 'Manual', 'Fit Table' (auto fit without stretch) or 'Fit Screen' (auto fit with table stretch); with automatic fitting, 'Cabinet Autofit Pos' sets the relative lower-flipper position (0% = bottom of screen); changing the mode in the settings also **applies the fit once right away** (upstream 2026-12-12, [raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)) |

**Per-Table Settings** (in 'Manual' mode, `F12` > **Point Of View**):
| Parameter | Description |
|-----------|-------------|
| Table X/Y Scale | 100% = real-world table size (Y and Z scaling are kept equal) |
| Horizontal/Vertical Offset | Fine-tune positioning |
| Window Top/Bottom Z Offset | Vertical alignment of the screen relative to playfield/glass |

## POV Camera Setup (In-Game)

1. Launch game and press **F12** to enter camera mode
2. Press **Plunger Key** to load auto-generated Window PoV
3. Use **MagnaSave keys** to navigate, **Flipper keys** to adjust values
4. Fine-tune **Window Top Z Offset** for vertical alignment
5. Set **Table XYZ Scale** to 100% for real ball size
6. Adjust **Vertical Offset** to align screen top with table back
7. Press **Start** to save to table-specific `.ini` file

### Day/Night Mode
Adjustable via POV settings. Tonemapper options:
- Reinhard classic
- Tony McMapFace custom
- Filmic modern

## Command Line

- `VPinballX.exe -PovEdit [file]` — Live-editing mode, export the new POV on exit
- `VPinballX.exe -Pov [file]` — Export POV and close
- `VPinballX.exe -Primary` — Force render on primary monitor

## See Also

- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — The rendering engine
- [Pincab Setup](Pincab%20Setup.md) — Physical cabinet display configuration
- [Screen Configuration](Screen%20Configuration.md) — B2S window positioning (separate system)
- [VPX Stereo 3D](VPX%20Stereo%203D.md) — 3D rendering modes
- [VPX VR Setup](VPX%20VR%20Setup.md) — Headset view model
- [VPX Latency](VPX%20Latency.md) — Rendering latency considerations
- [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md) — consolidated 10.8/10.9 split
