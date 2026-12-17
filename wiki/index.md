# Wiki Index

Catalog of all pages in this wiki.

## Overview

- [Overview](overview.md) — High-level synthesis of the virtual pinball ecosystem and how the projects connect

## Projects

- [B2S Backglass Server](projects/B2S%20Backglass%20Server.md) — Windows COM server displaying dynamic backglasses for VPX tables
- [DirectOutput Framework](projects/DirectOutput%20Framework.md) — C# framework connecting virtual pinball to physical feedback hardware
- [DMD Extensions](projects/DMD%20Extensions.md) — DmdDevice.dll toolbox routing DMD frames from games to real and virtual displays
- [FlexDMD](projects/FlexDMD.md) — In-process COM DMD renderer for VPX; drop-in UltraDMD replacement with scene-graph API
- [Pinscape Controller](projects/Pinscape%20Controller.md) — Open-source KL25Z-based cabinet controller for buttons, plunger, nudge, and outputs
- [PinUp Player](projects/PinUp%20Player.md) — Closed-source Windows media player rendering PuP Pack content across pincab displays
- [SSFImpactor](projects/SSFImpactor.md) — Software DOF controller emulating contactors/shakers as tactile audio for exciters
- [Visual Pinball X](projects/Visual%20Pinball%20X.md) — Pinball table simulator, editor, and physics engine
- [VPinballX Starter](projects/VPinballX%20Starter.md) — Version-routing launcher: starts the right VPX exe per table, config-driven
- [Vpxtool](projects/Vpxtool.md) — Cross-platform CLI for inspecting, extracting, verifying, optimizing, and launching VPX tables
- [VPinFE](projects/VPinFE.md) — Open-source cross-platform Python frontend for VPX/VPinball Standalone

## Concepts

### Tables, displays, and rendering

- [VPX 10.9 Overhaul](concepts/VPX%2010.9%20Overhaul.md) — Version lines 10.8 vs 10.9: BGFX renderer, Physics Profile 10.9 + conversion wizard + new-part defaults, OpenXR-only VR, built-in frontend
- [Backglass](concepts/Backglass.md) — Digital backglass panels with lamp animations (.directb2s files)
- [B2S Plugins](concepts/B2S%20Plugins.md) — B2S Backglass Server plugin architecture (DOF, PinUp Player)
- [DMD](concepts/DMD.md) — Dot Matrix Display for scores, animations, and game information
- [Altcolor](concepts/Altcolor.md) — DMD colorization formats: PAL, patched ROM, VNI, PAC, Serum
- [PuP Packs](concepts/PuP%20Packs.md) — PinUp Player media packs: installation, standalone status
- [VPX Lights and Rendering](concepts/VPX%20Lights%20and%20Rendering.md) — VPX lighting system: lightmaps, fading, shadows (Light Radius), reflections, HDR display output
- [VPX Stereo 3D](concepts/VPX%20Stereo%203D.md) — VR, 3D TV, and anaglyph stereoscopic rendering in VPX

### Cabinet hardware and setup

- [DOF Addressable LEDs](concepts/DOF%20Addressable%20LEDs.md) — WS2811/WS2812 strip and matrix controllers, wiring, configuration
- [DOF Output Controllers](concepts/DOF%20Output%20Controllers.md) — Hardware units driving physical feedback (LedWiz, Art-Net, etc.)
- [DOF Table Configuration](concepts/DOF%20Table%20Configuration.md) — Mapping VPX game events to DOF physical effects
- [DOF Toys and Effects](concepts/DOF%20Toys%20and%20Effects.md) — DOF logical devices (toys) and effect chaining system
- [Open Pinball Device](concepts/Open%20Pinball%20Device.md) — New USB HID interface standard for pinball cabinet controllers
- [Pincab Setup](concepts/Pincab%20Setup.md) — Physical pinball cabinet configuration with multiple monitors and feedback
- [Pinscape Pico](concepts/Pinscape%20Pico.md) — RP2040 second-generation Pinscape controller: interfaces, mapping, quirks
- [Screen Configuration](concepts/Screen%20Configuration.md) — Monitor layout via ScreenRes.txt and tablename.res files
- [VPX Accelerometer Input](concepts/VPX%20Accelerometer%20Input.md) — Acceleration vs velocity-based nudge input for cabinet controllers
- [VPX Latency](concepts/VPX%20Latency.md) — Input-to-display latency types and optimization strategies
- [VPX Plunger Input](concepts/VPX%20Plunger%20Input.md) — Position vs velocity-based plunger input for cabinet controllers
- [VPX View Setup](concepts/VPX%20View%20Setup.md) — VPX camera/projection modes (Perspective vs Window Projection)
- [VPX VR Setup](concepts/VPX%20VR%20Setup.md) — Operational VR configuration: OpenXR space references, PlayerVR positioning, AR passthrough, VR rooms, OpenComposite, ASW
- [VPX Quest Setup](concepts/VPX%20Quest%20Setup.md) — Native Meta Quest (Quest 3): sideload install, web-server table transfer, controller/haptics, Force VR Rendering, native passthrough

### VPX platforms and operation

- [VPX Debugging](concepts/VPX%20Debugging.md) — First-line troubleshooting, bisecting regressions, logs, frame capture, crash reporting
- [VPX Frontend](concepts/VPX%20Frontend.md) — Built-in table-wheel frontend (10.9.0): catalog scan, open-ended media types (incl. audio), attract-mode media capture, YAML layout themes, settings, jukebox, XR
- [VPX File Layout](concepts/VPX%20File%20Layout.md) — Per-table file organization, config paths, companion-file search priority, `medias/` media-type conventions
- [VPX 10.8 to 10.9 Migration](concepts/VPX%2010.8%20to%2010.9%20Migration.md) — Player-side transition: beta/Actions builds and the mainline-vs-Legacy choice, startup wizard, plugin/legacy paths, per-table B2S DMD, Nixie renderer priorities, alias/PAC/Pinemhi edge cases, migration tools (secondary source)
- [VPX Nixie Plugin](concepts/VPX%20Nixie%20Plugin.md) — Script-free DMD window with .nix layout files (formerly ScoreView)
- [VPX Standalone](concepts/VPX%20Standalone.md) — Cross-platform VPX builds: Linux, macOS, iOS, Android, Batocera

### Scripting (reference)

- [VPX Scripting](concepts/VPX%20Scripting.md) — VBScript API reference for VPX table programming

## Sources

- [B2S Wiki](sources/B2S%20Wiki.md) — Summary of 31 B2S Backglass Server wiki source files
- [DMD Extensions Docs](sources/DMD%20Extensions%20Docs.md) — Summary of 6 DMD Extensions documentation files
- [DOF Documentation](sources/DOF%20Documentation.md) — Summary of 25 DirectOutput Framework documentation files
- [FlexDMD Docs](sources/FlexDMD%20Docs.md) — Summary of 5 FlexDMD documentation files
- [Pinscape Build Guide](sources/Pinscape%20Build%20Guide.md) — Summary of 133 AsciiDoc files covering cabinet construction and the Pinscape platform
- [PinUp Popper Docs](sources/PinUp%20Popper%20Docs.md) — Summary of 80 mirrored PinUp Popper wiki HTML pages
- [SSFImpactor Guide](sources/SSFImpactor%20Guide.md) — Summary of the 15-page SSFImpactor user guide PDF
- [Unofficial Visual Pinball Wiki](sources/Unofficial%20Visual%20Pinball%20Wiki.md) — Summary of 51 community wiki files covering VPX, platforms, DOF, PuP, sound/SSF, the 10.8→10.9 transition (secondary source)
- [VPX Docs](sources/VPX%20Docs.md) — Summary of 40 Visual Pinball X documentation files
- [VPinballX Starter](sources/VPinballX%20Starter.md) — Summary of the starter repo incl. 116-commit history as changelog source
- [Vpxtool README](sources/Vpxtool%20README.md) — Summary of the vpxtool usage README (single-file collection)

## Meta

- [References](references.md) — Link-only external references (linked, not integrated as raw sources)
- [VPX Merging Tool](references.md#tools-frontends-and-libraries) — Link-only reference: Major Frenchy's per-table packaging/migration tool for 10.8→10.9 migration (accepted link-only 2026-12-06)
- [AGENTS.md](AGENTS.md) — Agent instructions, wiki conventions, structure, and maintenance workflows
- [Word Index](word-index.md) — Auto-generated word search + concordance of the most common words, rebuilt on every site build
