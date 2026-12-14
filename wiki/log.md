# Wiki Log

Chronological record of wiki operations.

## [2026-12-14] ingest | One collection moved: **Unofficial Visual Pinball Wiki** (dekay, secondary, upstream 2026-12-13 HEAD `9014b3a` "Serum .crz no longer supported in 10.9 as of 2026-12-12", 3 commits since the ingested `468c61f` — `c01d1b5` sidebar link fix + `7d400e3`/`9014b3a`; clone deepened to diff locally; docs delta: Altcolor.md + File-Layout.md + _Sidebar.md) — **Serum `.crz` drop wave**: Altcolor.md's intro now names Serum's `cROMc` format only and its §Serum Plugin **retracts the "VPinball auto-generates a `.cromc` for any older `.crz` it finds at runtime" claim**, replacing it with "support for the older `.crz` format was dropped in VPinball 10.9+ in December 2026" (citing upstream vpinball commit `ff6a338`) — the previously flagged secondary-only/unverified auto-generation claim is now resolved by retraction; File-Layout.md's serum tree entries become `xxx.cromc`-only (full tree + §Serum snippet, matching the Primary FileLayout.md of 2026-12-13); `_Sidebar.md` repoints `ScoreView-Plugin` → `Nixie-Plugin` (fixes the 2026-12-12 page rename link). Updated Altcolor (format-ladder row now `.cROMc`, migration bullet rewritten, conflict note updated), Unofficial Visual Pinball Wiki source page (new Key Facts bullet + Serum-format conflict entry updated), Visual Pinball X (Serum extension bullet gains the secondary alignment + drop citation). No version-split changes to file (`.crz` drop already recorded under 10.9 on Altcolor/project page). Other collections unchanged (VPX Docs `5d29c29` — no docs/ delta in the recent source-only range, DMD-Extensions `f8a8e90`, B2S `fbec2d6`, DOF `df6e008`, FlexDMD `6357c18`, pinscape-build-guide `0b0eb71`, VPinballX-Starter `ad715a3`, vpxtool README); PUP/site not re-crawled this run. No operator directives this run; no new-source proposals (none encountered).
## [2026-12-13] ingest | Three collections moved. **VPX Docs** (primary, upstream 2026-12-13 HEAD `5d29c29` "Live Editor: edit table information", 13 commits since the ingested `232ad83`; clone deepened from depth-1 to diff locally; docs delta: Build Differences.md, FileLayout.md, Script API Reference.md) — ① **download artifact names / Legacy-vs-mainline split**: Build Differences.md gains §Download artifact names — the cross-platform flavor (frontend + player + full editor) is the default distribution with unqualified `VPinballX-<version>-<platform>-...` names; the legacy Windows editor builds are `VPinballX-Legacy_BGFX-…`/`-Legacy_GL-…`/`-Legacy_DX9-…` (Windows only, legacy editor, deprecated VBScript interpreter) → Visual Pinball X §Build Flavors + new chronological bullet; ② FileLayout serum tree entry `.crz` → **`.cROMc`** → VPX File Layout tree + project-page bullet; ③ **`PlaySound` voice semantics** rewritten (negative loopcount loops indefinitely; useexisting 0 = new voice, non-infinite sounds may overlap / 1 = reuse first existing voice; restart applies when reusing; infinite loops never overlap) → VPX Scripting §Audio + project-page bullet. Rest of the range source-level with no fetched doc touched (noted on the source page, not filed): Live Editor wave (edit table information, minimize button, FPS-overlay toggle fix, script-view persistence, cross-instance copy/paste with the Win32 editor), Serum plugin wave (libserum 3.0.0 cROMc-only, speaker-light publishing, Serum v1 output dropped, GPLv2-or-later, libdmdutil bump), `cvpmDips.ComposeWord` NVRAM fix, libaltsound 0.6.8, CI artifact rename. **DMD Extensions Docs** moved (upstream 2026-12-12 `f8a8e90`, 3 commits since `befa147`; docs delta: README.md, PACKAGE.md, build-nuget/README.md) — **Serum section rewritten for libserum 3.0.0**: loads only `.cROMc` (`.cRZ`/`.cROM`/v1 not loaded, renaming doesn't convert, get a compatible `.cROMc` from the author), v2 colorizations named after the game folder (`cp_16/cp_16.cROMc`), scenes + scaling now part of the colorization, 30-second load delay for unsigned 3.0-format files (not 2.8.2-compatible ones), Serum priority over VNI/PAL/PAC in the same folder, DLL override via matching PPUC/libserum release DLLs (library link moved zesinger → PPUC); NuGet `SERUM_VERSION` 2.8.2 → 3.0.0; bundled zedmd binaries at 0.12.0 (binary-only commits, nuget still pins 0.11.0) → DMD Extensions §Colorization + source page. This **resolves the standing Serum `.crz`/`.cromc` CONFLICT** on Altcolor (secondary claim now corroborated by both Primary sources; the runtime auto-generation claim stays flagged as secondary-only/unverified) and on the Unofficial Visual Pinball Wiki source page. **Unofficial Visual Pinball Wiki** (dekay, secondary, upstream 2026-12-12/13 `468c61f`, 4 commits since `c0fea43`; docs delta: page rename + Linux.md + transition guide) — ① `ScoreView-Plugin` page **renamed to `Nixie-Plugin`** (opening line now "The Nixie Plugin is used…"; body still ScoreView/`.scv` wording) → VPX Nixie Plugin citations repointed, conflict note re-scoped; ② transition guide gains **§Choosing a Build** (mainline vs Legacy build, three niche use cases for Legacy — traditional editor / PAC / Pinemhi; **official beta releases now exist**; mainline not in x86) and **re-revises the Nixie guidance, retracting "disable Nixie"**: Nixie is now an ancillary requirement for some Spike 2 emulation options — set the Scoreview **Renderer Priorities** instead (PUP 5 / B2S 3 / Nixie 1) or the FullDMD screen won't show on Nixie-activating tables; SlimDMD users want Nixie highest → migration page §Choosing a Build + §Installing + Nixie bullet rewritten, VPX Nixie Plugin transition note rewritten (history kept); ③ Linux.md: **Batocera transitioned X11 → Wayland via labwc** → VPX Standalone §Desktop/Linux Windowing. Updated Visual Pinball X, VPX 10.8 to 10.9 Migration, VPX Nixie Plugin, Altcolor, VPX File Layout, VPX Scripting, VPX Standalone, DMD Extensions, VPX Docs source page (refresh 2026-12-13), DMD Extensions Docs source page (refresh 2026-12-13), Unofficial Visual Pinball Wiki source page, index.md. Other collections unchanged (B2S `fbec2d6`, DOF `df6e008`, FlexDMD `6357c18`, pinscape-build-guide `0b0eb71`, VPinballX-Starter `ad715a3`, vpxtool README); PUP/site not re-crawled this run. No operator directives this run; no new-source proposals (none encountered).

## [2026-12-12] ingest | One collection moved: **VPX Docs** (primary, upstream 2026-12-12 HEAD `232ad83` "build: require SSE4.2 on x64 Linux and MinGW", 8 commits since the ingested `dd38ab8`; clone is depth-1 so the diff was taken from a throwaway /tmp clone; docs delta: Changelog.txt only) — texture-format / image-decoding wave: BC7-less GPUs supporting both S3TC and ASTC now get **ASTC 4x4**, max-size downscale dimensions snap to **multiples of 4** so D3D11/12 and WebGPU can compress them, oversized textures downscale **2-3× faster** with **premultiplied alpha** (no transparent-edge color bleed), and FreeImage moves to **libjpeg-turbo** (1.2-1.4× faster decoding; greyscale JPEGs now sRGB) → new chronological bullet on Visual Pinball X. Also filed: the **DMDUtil plugin's debug frame dump** (original / luminance / as-sent-to-device frames to a folder — plugin list entry) → DMD §Physical DMDs + project-page bullet; **cabinet autofit now applies the fit once right away when the mode is changed in the settings** and **viewport rotation restricted to quarter turns (0/90/180/270) in all view modes** → VPX View Setup rows + project-page bullet; **heavy-ball sink-through at a moving plunger tip fixed** → project-page bullet. Highlights-section alignments needing no new filing: 'Android (13+)' → 'Android (14+)' and the theme-sounds/attract/`Logo` summary bullet (both consistent with the 2026-12-10 Frontend.md/Mobile.md wave). Rest of the range source-level with no fetched doc touched (noted on the source page, not filed): SSE4.2 requirement for x64 Linux/MinGW builds, `pkgconf` brew build dependency, tournament-file-export hang fix attempt, texture-compression warn/audit commit, FreeImage bump retiring STBI, plunger tip-hit filtering (`Collide()`-aware), misc build fixes. Updated Visual Pinball X, VPX View Setup, DMD, VPX Docs source page (refresh 2026-12-12). Other collections unchanged (B2S `fbec2d6`, DOF `df6e008`, FlexDMD `6357c18`, DMD-Extensions `befa147` — already accounted CI-only on 2026-12-11, pinscape-build-guide `0b0eb71`, dekay `c0fea43` — already ingested 2026-12-10, VPinballX-Starter `ad715a3`, vpxtool README); PUP/site not re-crawled this run. No operator directives this run; no new-source proposals (none encountered).

## [2026-12-11] ingest | One collection moved: **VPX Docs** (primary, upstream 2026-12-10 HEAD `dd38ab8` "android: bump min sdk to 34 for latest bgfx", 23 commits since the ingested `3e95f41`; clone deepened from depth-1 to diff locally; docs delta: Changelog.txt, FileLayout.md, Frontend.md, Mobile.md) — frontend **attract-annotation / theme-sounds** wave: jukebox attract mode now filters theme layouts through explicit per-element **`attract: true`** (only opted-in elements are drawn; bundled themes show table medias but hide information/filename/wheel/wheel-guide, a wheel stays hidden unless it opts in, annotation-free themes draw nothing in jukebox mode — replaces the 'wheel cells not rendered' wording), the theme `media` element accepts **audio files** (`.mp3`/`.ogg`/`.opus`/`.wav`/`.flac`) through the backglass output at table audio volume, play-once with start-trigger restarts (nav sound effect example), referencing media types gain **`Logo`**, text conditional blocks gain **media-presence keys** (`{#media:Logo}` / `{#no-media:Logo}`) and **markdown images** of theme/table media, and FileLayout adds **`(Logo)`** (title logo) to the media-type conventions → VPX Frontend (jukebox bullet, element table, text bullet, attract bullet, Audio Media note), VPX File Layout (conventions table), new chronological bullet on Visual Pinball X. Second theme: **tournament file generation reworked** (Changelog.txt — 'Generate Tournament File' on the in-game menu home page, only listed when tournament mode is possible, or the **'Create Tournament File'** input action, default `Left Alt + 1`, replacing the 10.8 pause menu and Lockbar + Start) → new chronological bullet on Visual Pinball X. Third: **Android minimum raised 13 → 14** (64-bit) in Mobile.md → VPX Standalone, Visual Pinball X, VPX 10.9 Overhaul. Rest of the range source-level with no fetched doc touched (noted on the source page, not filed): tournament-mode robustness/locked-table interplay, dmdutil dump-path rework, libdof/bgfx bumps (Vulkan frame pacing), PUP label `\r` fix, cabinet autofit one-shot, quarter-turn viewport rotation, VPZ folder-watcher fixes, editor undo/multi-edit fix on hidden parts, standalone console attach + windowed MinGW build + app icon, Android min SDK 34. Updated VPX Frontend, VPX File Layout, VPX Standalone, VPX 10.9 Overhaul, Visual Pinball X, VPX Docs source page. **DMD Extensions Docs** moved (upstream 2026-12-10 `befa147`, 2 commits since `7d45643`: native DMD window shown without activation + CI archive extraction) — code/CI level, no doc delta, nothing filed. Other collections unchanged (B2S `fbec2d6`, DOF `df6e008`, FlexDMD `6357c18`, pinscape-build-guide `0b0eb71`, dekay `c0fea43`, VPinballX-Starter `ad715a3`, vpxtool README); PUP/site re-crawled 2026-12-11 — no committed baseline to diff, treated as crawl noise (consistent with prior runs), observation updated on the PinUp Popper Docs source page: the current crawl's 81 `site-index.json` entries are 80 real top-level pages (all mirrored as HTML, unchanged count) plus the self-referential crawler artifact, now recorded at the nested path `doku.php?id=https:www.nailbuster.com:wikipinup:doku.php`. No operator directives this run; no new-source proposals (none encountered).

## [2026-12-10] ingest | Two collections moved. **VPX Docs** (primary, upstream 2026-12-09 HEAD `3e95f41` "Frontend: fix VPX play count parsing", 7 commits since the ingested `5fccfb3`; clone deepened from depth-1 to diff locally; docs delta: **LiveUI.md only**): live-editor play-session wave — tweak mode is now opened from an edit session ('Table' > 'Live Table Editor' in the Win32 editor, 'Tweak Mode' in the live editor, or a new **`F7`** shortcut row 'Tweak mode (Edit mode only)'), the in-game UI 'Live Editor' entry loses its 'tables launched from the main editor' condition (now keyboard-only, not in VR), and edit-mode menu bar play buttons gain a **cabinet play test** alongside desktop (`F5`) / VR (`Shift + F5`) → new modes paragraph + shortcut-list updates in the LiveUI section and a new chronological bullet on Visual Pinball X. Rest of the range source-level with no fetched doc touched (noted on the source page, not filed): frontend play-count parsing fix, autosave tables out of the catalog, empty-catalog explanation, outliner on locked tables, Save As honoring the selected type. **Unofficial Visual Pinball Wiki** (dekay, secondary, upstream 2026-12-09 `c0fea43` "Fixed some links, tempered Nixie guidance.", the only commit since the ingested `ec33643`; transition guide only): the blanket 'disable Nixie during the transition' advice is **scoped to 3-screen FullDMD cabinets** (section renamed 'Full DMD Users vs Nixie'; DMD-sized-third-screen / non-FullDMD users told to leave Nixie on), with a note that raising the B2S/PUP priority above Nixie in the Scoreview display settings is the more technically correct handling (a dev intimated Nixie may later gain non-DMD functions); the 'irrelevant to cab users' argument and the 'ini location can't be changed' claim dropped; anchor links fixed → Migration page Nixie bullet and VPX Nixie Plugin §Transition Note reworded (the old 're-enable once B2S DMD is in place' paraphrase removed as no longer guide-supported). Updated Visual Pinball X, VPX 10.8 to 10.9 Migration, VPX Nixie Plugin, VPX Docs source page (refresh 2026-12-10), Unofficial Visual Pinball Wiki source page. Other collections unchanged (B2S `fbec2d6`, DOF `df6e008`, FlexDMD `6357c18`, DMD-Extensions `7d45643`, pinscape-build-guide `0b0eb71`, VPinballX-Starter `ad715a3`, vpxtool README); PUP/site re-crawled 2026-12-10 — no committed baseline to diff, treated as crawl noise (consistent with prior runs), but one observation noted on the PinUp Popper Docs source page: the current crawl's 80 `site-index.json` entries are 79 real top-level pages plus a self-referential crawler artifact at a nested path — flagged so future runs do not misread it as a page removal. No operator directives this run; no new-source proposals (none encountered).

## [2026-12-09] ingest | One collection moved: **VPX Docs** (primary, upstream 2026-12-08 `5fccfb3` "make raw keyboard input on windows the default again", 17 commits since the ingested 2026-12-07 `a3f854d`; clone depth-1 so the diff was taken via the GitHub compare API; docs delta: Changelog.txt, Frontend.md) — frontend **theme blur/fit** wave: the theme `media` element gains **`fit`** (`contain` default letterboxed / `cover` fill-and-crop) and **`blur`** (GPU-blurred variant for backdrop effects; blurred backglass falls back to playfield), **no implicit backdrop** (a blurred background is authored as a media element, usually first), bundled **`vertical-carousel`** theme next to `base`, `Frontend.Theme` empty/unknown → `base` (first theme found when no `base`), aspect-variant picking changed to nearest (wider preferred on ties); the 2026-12-08 changelog rewrite describes themes as selected per display — all → VPX Frontend (element table, intro, variant bullet, discovery/selection bullet, settings row) + new chronological bullet on Visual Pinball X. Second theme: HDR options consolidation — **'HDR Output Format' promoted out of experimental** (default HDR10 with scRGB fallback; the 'HDR10 only' mode removed, commit `135d66a`) and **'HDR Highlight Mapping' moved out of experimental** (BT.2390 per-component/hue-preserving or custom spline default; the 2026-12-05 'changeable live' marker gone, noted as history) → HDR Display Output (10.9.0) section on VPX Lights and Rendering restructured + revision clause on the Visual Pinball X HDR bullet. Also: raw-keyboard misbehavior cases gain **external Frontends** on VPX Latency, VPX 10.9 Overhaul and Visual Pinball X (mid-range commit `8fba00e` had defaulted it off, HEAD `5fccfb3` made it default-on again — noted on the source page only, docs wording unchanged). Remaining commit range source-level with no fetched doc touched (noted on the source page, not filed): Live Editor VPZ folder-pack hot-reload (`VPZFolderWatcher`), libdof bump (toy fading curve), ancillary-display stale frames, audio lifetime, in-place table-settings overrides on table switch, Windows version resource, SSR/AA default flips. Updated VPX Frontend, VPX Lights and Rendering, VPX Latency, VPX 10.9 Overhaul, Visual Pinball X, VPX Docs source page (refresh 2026-12-09). Other collections unchanged (B2S `fbec2d6`, DOF `df6e008`, FlexDMD `6357c18`, DMD-Extensions `7d45643`, pinscape-build-guide `0b0eb71`, dekay `ec33643`, VPinballX-Starter `ad715a3`, vpxtool README last touched upstream 2026-11-09 `92f406b`); PUP/site re-crawled with mtime-only churn (no committed baseline to diff — treated as crawl noise, consistent with prior runs). No operator directives this run; no new-source proposals (none encountered).

## [2026-12-08] ingest | One collection moved: **VPX Docs** (primary, upstream 2026-12-07 `a3f854d` "tweak wording", 17 commits since the ingested 2026-12-06 `d01d65f`; clone depth-1 so the diff was taken via the GitHub compare API; docs delta: Changelog.txt, Changelog_Scripts.txt, Command Line.md, CommandLineParameters.txt, Frontend.md, Lights.md, Upgrading Table 10.9.0.md) — frontend **media-capture** wave: the built-in frontend captures a table's medias by running it in attract mode ('Capture media' for the selected table from the table menu / media manager, 'Capture all missing medias' batch over the catalog from the settings' 'Media capture' section; each enabled display — playfield/backglass/score view/topper — yields an H.264 `.f4v` video or a `.webp` still per `Frontend.CaptureMode`, written to the table's `medias` folder as `(Playfield)`/`(Backglass)`/`(ScoreView)`/`(Topper)` media replacing same-name files; muted, VR/stereo-free run with hidden/offscreen outputs, `Frontend.CaptureStartupWait` simulated-attract delay, `Frontend.CaptureVideoLength` cap with attract-loop early end, 'Exit Game' cancels; full `Frontend.Capture*` settings row) and the matching CLI **`-CaptureAttract spec.json` JSON capture specification** (Command Line.md §Capture specification — what the frontend capture uses; legacy positional form documented as QOI sequences of playfield + shown backglass) → new §Media capture on VPX Frontend + settings rows, CLI block + table rows on Visual Pinball X, note in VPX File Layout §Media Type Conventions, one-liner on VPX 10.9 Overhaul. Second theme: per-light **'Light Radius'** (radius of the light emitting surface; sets both the reflected light-spot size on balls and raytraced-ball-shadow softness; defaults 0.45 × bulb mesh size for bulbs / 10 VP units for other lights; loaded tables keep reflection values but shadows change — inserts softer at 2×, bulbs >~11 units sharper, former fixed 5 VP units; radius 5 restores old shadows) — new §Light Radius on VPX Lights and Rendering, upgraded Shadows bullet (Lights.md rewrite) + Upgrading 10.9.0 bullet on the project page. Also filed: theme `wheel` extensions (**vertical** orientation, **spoke** `rotation`/`pivot` layout, `cells` 1–31, `unselected-alpha`) + `{description}` text placeholder; the 2026-12-07 changelog rewrite of the theme bullet (YAML documents, LiveEditor "as powerful (maybe even more)") **resolves the standing color-keyed-image CONFLICT note** on VPX Frontend (marked resolved, history kept); screen-space **refraction / desktop-backdrop draw-order** fix (new short section on VPX Lights and Rendering); **`UltraDMD_Options.vbs` 1.1** (UltraDMD full-color/text-color/size/position options become in-game UI 'Table Options' page options, `ShowDMDOptions` points there) on VPX Scripting §System Script Updates + DMD §VPX 10.9 B2S Plugin DMD. Remaining commit range source/shader/test level with no fetched doc touched (noted on the source page, not filed): Wayland HDR init fix, further HDR pipeline rework, vector-field multi-edit fix, light-radius quirks/clamp, backplate depth unification, flasher shader fixes, VPZ folder packs replaced only after complete saves. Updated VPX Frontend, Visual Pinball X, VPX Lights and Rendering, VPX File Layout, VPX Scripting, DMD, VPX 10.9 Overhaul, VPX Docs source page (refresh 2026-12-08), index.md. Other collections unchanged (dekay at ingested `ec33643`, B2S `fbec2d6`, DOF `df6e008`, FlexDMD `6357c18`, DMD-Extensions `7d45643`, pinscape-build-guide `0b0eb71`, VPinballX-Starter `ad715a3`, vpxtool README unchanged); PUP/site re-crawled with mtime-only churn (no committed baseline to diff — treated as crawl noise, consistent with prior runs). No operator directives this run; no new-source proposals (none encountered).

## [2026-12-07] ingest | Two collections moved, both tiny deltas. **VPX Docs** (primary, upstream 2026-12-06 `d01d65f` "android: include native symbol tables in release bundle", 22 commits since `3aca4b6`; docs delta: **Mobile.md only** — clone is depth-1 so the diff was taken via the GitHub compare API): the mobile long-press table menu gains **view script** and split reset targets (**picture / cache / settings**), plus a new **Reset Cache** paragraph (removes first-run prepared files such as compressed textures, rebuilt on next start — try it if a table looks wrong after an update) → filed as a new **Mobile table menu** bullet in VPX Standalone §Mobile Specifics. Rest of the commit range is source/test level with no fetched doc touched (noted on the source page, not filed): light radius as an authored persisted property, adaptive ball-playfield reflection filtering, PUP label/video fixes, plugin no longer replacing the VPX crash handler, mobile/Android/iOS fixes, dep bumps (SDL 3.4.22, bgfx.cmake, pinmame). **Unofficial Visual Pinball Wiki** (dekay, secondary, upstream 2026-12-06 `ec33643` "Corrected name of PinUP Player", the only commit since `ec092fe`; the GitHub wiki has no compare API and the clone is depth-1, so the diff was taken from a throwaway `/tmp` clone): the transition guide's list of subcomponents drawn into VPX as plugins now reads **PinUP Player** instead of "Pinup Popper" — the paraphrase on VPX 10.8 to 10.9 Migration corrected accordingly (consistent with the wiki's PinUp Player / PinUp Popper-frontend distinction). Updated VPX Standalone, VPX 10.8 to 10.9 Migration, VPX Docs source page (refresh 2026-12-07), Unofficial Visual Pinball Wiki source page. Other collections unchanged (B2S `fbec2d6`, DOF `df6e008`, FlexDMD `6357c18`, DMD-Extensions `7d45643` unchanged since last run, pinscape-build-guide `0b0eb71`, VPinballX-Starter `ad715a3`, vpxtool README `92f406b`); PUP/site not re-crawled this run. No new-source proposals (none encountered).

## [2026-12-06] ingest | Unofficial Visual Pinball Wiki (dekay, secondary, upstream 2026-12-05 `ec092fe` "And another…", 6 commits since the ingested 2026-12-01 `895044e`; docs delta: **one new page** `Transitioning-to-10.9-from-a-10.8-Install.md` (33 KB, 247 lines) + `_Sidebar.md` link, the clone being shallow so the delta was taken by deepening it to reach `895044e`) — 10.8→10.9 player-side transition guide filed on a **new concept page [VPX 10.8 to 10.9 Migration](concepts/VPX%2010.8%20to%2010.9%20Migration.md)** (marked Secondary): coexisting installs (per-minor-version ini folder), GitHub **Actions build** install (login required for the `VPinballX_BGFX-10.9.0-…-windows-x64-Release.zip` artifact, no "GL" build, 64-bit), `-edit` for the classic editor + F12 for all settings, **automatic settings migration** from 10.8, screen-by-screen **startup wizard** (mode / displays / playfield-backglass-scoreview-topper assignment / cabinet dimensions / table folder) + per-controller default-mapping prompt, BGFX backends (D3D11/D3D12/Vulkan/OpenGL; DX11 dev default) with Frame Pacing + 1 prerendered frame, six-speaker audio assignment, coin-door keys still in `VPMKeys.vbs`, plugin enable list + **legacy-path configuration** (Pinmame/PUP/Serum/VNI), nudge tuning (Emulated tilt plumb off with a real bob, Cabinet Weight, sensor unit = controller Dynamic Range, velocity only on Pinscape/Pico/Dude's Cab beta), plunger velocity unit ≈**19.0 custom** workaround for the `Pinscape Plunger Velocity` under-force report (vpinball #4055), **disable Nixie during the transition** (reported clash with FullDMD B2S, phrased as an observation), **per-table B2S-plugin DMD placement** (Edit B2S → Add DMD → Automatically Position, keys on pure black), PUP **Edit Screens.Res** for DMD-over-video, DOF plugin config folder `%APPDATA%\Vpinball\10.9\directoutput`, `.pac` unsupported by any plugin (disable B2S per table), **`alias.txt`** (global `VPMAlias.txt` not read, per-table single-line file preferred), Pinemhi workarounds (legacy layout + Pinmame/B2S plugins off), legacy-layout edge cases (`user` folder must be copied next to the tables; built-in frontend needs `medias/`), migration tools **Major Frenchy's VPX Merging Tool** / **PinballX Database Manager**. Created VPX 10.8 to 10.9 Migration; updated VPX 10.9 Overhaul (new §Migrating from a 10.8 Installation), VPX File Layout (alias.txt, `user/` folder, migration tools), VPX Frontend (media requires the new layout; own media capture), DMD (new §VPX 10.9 B2S Plugin DMD), PuP Packs, VPX Nixie Plugin (§Transition Note), Altcolor (PAC table-override escape hatch), VPX Accelerometer Input + VPX Plunger Input (community tuning addenda), DirectOutput Framework (10.9 config folder), Unofficial Visual Pinball Wiki source page (coverage row, key fact, conflicts, filing), index.md. CONFLICT opened: the guide's "DOF Plugin **requires** the B2S Plugin" vs the Primary plugin list documenting DOF as an independent built-in plugin — scoped to cabinets keeping legacy B2S/Pinmame and noted on DirectOutput Framework + the migration page

## [2026-12-06] ingest | VPX Docs (primary, upstream 2026-12-06 `3aca4b6`, 1 commit since `bdc38aa`; docs delta: Changelog.txt only) — one-line HDR clarification: the experimental **'HDR Output Format'** scRGB path "comes at slightly lower performance, but with higher fidelity and better look of the liveUI" → merged into the 'HDR Output Format' bullet in the **HDR Display Output (10.9.0)** section on VPX Lights and Rendering and the chronological HDR bullet on Visual Pinball X. Remaining commit content is source/shader/test level (Live Editor ball-deletion fix, capture-spec, script panel) with no fetched doc touched. Observed outside this collection's **docs-only sparse checkout** (not filed): upstream [make/README.md](https://github.com/vpinball/vpinball/blob/master/make/README.md) adds `python3-jinja2` to the documented Debian/Ubuntu build dependencies. Updated VPX Lights and Rendering, Visual Pinball X, VPX Docs source page (refresh date 2026-12-06). No operator directives this run; other collections unchanged (B2S `fbec2d6`, DOF `df6e008`, FlexDMD `6357c18`, DMD-Extensions `7d45643`, pinscape-build-guide `0b0eb71`, VPinballX-Starter `ad715a3`, vpxtool README last touched upstream 2026-11-09 `92f406b`), PUP/site re-crawled with mtime-only churn (no committed baseline to diff — treated as crawl noise), no new-source proposals (the guide's **VPX Merging Tool** is already an open proposal branch `source/vpx-merging-tool`; the **PinballX Database Manager** page on forums.gameex.com returns 403 to crawlers, so it is not proposed for ingest)

## [2026-12-05] ingest | VPX Docs (primary, upstream 2026-12-05 `bdc38aa`, docs delta: Changelog.txt only — commits `b9d041f` gate swing values, `06b04bc` HDR pipeline revamp; ~20 engine commits between `8816d23` and `bdc38aa` touch no docs) — HDR wave: SDR white level + HDR headroom now followed **live while playing** when the OS reports them (Windows display config changes, Wayland compositor, window moved to another display; OS HDR on/off needs a restart), macOS uses the **current EDR headroom** (follows display brightness) with HDR10 SDR white at 100 nits, experimental options 'HDR Output Format' (scRGB/HDR10 preference), macOS 'Color Managed SDR Output', live-changeable 'HDR Highlight Mapping' (ITU-R BT.2390 curve or custom spline default, clipping left to the display), 'HDR Ancillary Windows' (backglass/score view/topper in the playfield HDR format on HDR displays) — new canonical **HDR Display Output (10.9.0)** section on VPX Lights and Rendering also files the base Wide Color Gamut feature (tonemapper-ignore option, exposure scale, Win11 HDR calibration, bloom disable) not previously filed; gate-swing revision: 10.9 new-part gate defaults gain **Gravity Factor 3 / Damping 0.975** (swing period ~0.35 s like a real gate, was ~1.3 s at 0.25 / 0.985; loaded tables keep their values) merged into the new-part defaults table on VPX 10.9 Overhaul. Updated VPX Lights and Rendering (new HDR section), VPX 10.9 Overhaul (defaults table + revision bullet), Visual Pinball X (chronological bullets), VPX Docs source page, index.md. No directives this run; other collections unchanged (B2S fbec2d6, DOF df6e008, FlexDMD 6357c18, DMD-Extensions 7d45643 CI-only, pinscape 0b0eb71, dekay at ingested 895044e, Starter ad715a3, vpxtool unchanged, PUP not crawled this run); no new-source proposals (wave is code-level; no unregistered authoritative sources encountered)

## [2026-12-03] ingest | VPX Docs (primary, upstream 2026-12-03 `8816d23`, 29 commits since the 2026-12-02 `3c345b0` snapshot; docs delta: Changelog.txt, Changelog_Scripts.txt, FileLayout.md, Frontend.md, PhysicValues.txt, PhysicsPM5.txt, Upgrading Table 10.9.0.md) — physics-defaults / theme wave re-ingested: 10.9-profile **new-part defaults** (VPW-nFozzy-derived 3" flipper 20.6/114.6/11.8 at Mass 1.14 / Elasticity 0.88 / Falloff 0.15 / Friction 0.9 / Return 0.055, rubbers 0.9/0.17/0.9, post rubbers 0.9/0.15/0.9, gates Height 56, plungers Stroke 141 / Pull Speed 0.25 / Release Speed 100, new physics materials starting at the default wall's 0.3/0.3; loaded tables keep their values; template/example tables add Strength 2200 + EOS Torque 0.75), rewritten tuning ranges (Coil Ramp Up 0-3, Return 0.04-0.09, EOS Torque 0.6-0.75 over 6-10 deg, lower-end Strength, flipper Scatter Angle not used), new flipper-inertia k = 0.88 for the new default, **gate bracket side plates reach 5% of the gate length below the axle** (real axle ~52 VPU, Height 50 caught balls) -> wizard **Gates** step + Audit & Fix flagging, wizard Manual Checks now list nFozzy/VPW and JP routines, GGX/Smith masking of glossy env + point-light rims, Frontend **themes reworked into layout.yaml draw sequences** (media/text/wheel/list on a normalized canvas, markdown placeholders, theme fonts, wheel bands) with **open-ended media types** (`(ScoreView)` added, `Audio*` = sound; changelog feature bullet still describes the color-keyed image themes -> flagged as CONFLICT), FileLayout zero-install media-type conventions, scripts 3.62 `cvpm*`/`vpm*` fix wave + Controller.vbs 1.3. Updated VPX 10.9 Overhaul (new-part defaults table, wizard Gates step, gate-plate geometry), VPX Frontend (Media + Themes), VPX File Layout (media-type conventions), VPX Scripting, VPX Lights and Rendering, Visual Pinball X (chronological bullets), VPX Docs source page (+PhysicValues/PhysicsPM5/JP's VPX Physics 2026 rows), index.md. No directives this run; other collections unchanged (B2S fbec2d6, DOF df6e008, FlexDMD 6357c18, DMD-Extensions 7d45643 CI-only, pinscape 0b0eb71, dekay at ingested 895044e, Starter ad715a3, vpxtool unchanged); no new-source proposals (the wave's physics references — JP's VPX Physics 2026 pdf/mat/vpp — ship inside the registered VPX docs snapshot)

## [2026-12-03] update | log.md convention switched to newest-first: existing 64 entries reversed (content untouched), AGENTS.md (+wiki mirror) and nightly prompt now prepend new entries below the intro; past entries remain immutable

## [2026-12-03] ingest | VPX Docs (primary, upstream 2026-12-02 `3c345b0`, 12 commits since the 2026-12-01 `42ab922` snapshot) — physics-profile finalization wave re-ingested: Physics Profile 10.9 finalized + editor 10.8→10.9 conversion wizard, Upgrading Table 10.9.0.md gains §Physics profile (behavior lists, flipper-inertia k table, rubber-friction tables, re-test checklist), flipper tuning guidance rewritten (k = 3*I_shape/r^2, Mass/k default), Gate.TwoWay runtime semantics (Script API Reference/CommandReference), VR.md interactive-UI panel positioning, Command Line -Minimized re-specified (with -Play disables the debugger, not the pause menu), raw keyboard input + Raw Keyboard Input setting, 13-area touch rework, Escape -> Exit Game action, Meta Quest in 10.9.0 platform list. Updated VPX 10.9 Overhaul (finalization wave, conversion wizard, Input Reworks sections), Visual Pinball X (chronological bullets + CLI table), VPX VR Setup, VPX Standalone, VPX Latency, VPX Scripting (Gate element), VPX Docs source page, index.md. No directives this run; other collections unchanged (dekay at ingested 895044e, DMD-Extensions CI-only, PUP/pinscape no delta); no new-source proposals (no unregistered authoritative sources encountered)
## [2026-12-02] create | VPX Quest Setup: native Meta Quest (Quest 3) consolidation — sideload (GitHub Actions quest APK, adb/SideQuest), web-server table transfer, Quest controller map + haptics + X menu, Force VR Rendering Mode, ScoreView/Backglass displays, XR_FB_passthrough native passthrough, Vulkan/OpenGLES + storage/app-creep quirks, ROM troubleshooting; index.md entry; See-Also from Standalone, VR Setup, 10.9 Overhaul, Pinscape Pico, Nixie
## [2026-12-02] query | Native VPX on Meta Quest (Quest 3): answered from VPX Standalone + VPX VR Setup + Mobile.md — sideload via adb/SideQuest (GitHub Actions quest APK), web-server table transfer, OpenXR BGFX + XR_FB_passthrough, controller haptics, Force VR Rendering Mode
## [2026-12-02] update | Corrected over-inferred claim: "B2SLegacy plugin removed" -> changelog-supported statement "B2S plugin enabled by default as the backglass renderer" (plugin list quote; [Plugin.B2SLegacy] 10.8.1 ini key noted as absent from the 10.9 plugin set) in VPX project page, VPX Docs source page, VPX 10.9 Overhaul
## [2026-12-02] ingest | Split VPX version concepts: new page VPX 10.9 Overhaul (10.8/10.9 version-line table, BGFX rendering, Physics Profile 10.9, OpenXR-only VR, in-game frontend/sensor UI, VPZ/Nixie/Opus stack changes) consolidated from VPX project page + concept pages; VPX project page gained Version Lines section; See-Also links added on 12 VPX concept pages; index.md updated
## [2026-12-02] update | Deduped FlexDMD architecture diagram: single rendered copy kept on FlexDMD project page (removed in-page duplicate + embeds on DMD Extensions and DMD pages, replaced by cross-links)
## [2026-12-02] ingest | Unofficial Visual Pinball Wiki (dekay, secondary, upstream 2026-12-01 `895044e` "Write up profile support") — File-Layout.md gains a §Profiles section on VPinball's per-device profile support, corroborating the Primary `Global/ProfileName` override-priority rule

- **Updated [VPX File Layout](concepts/VPX%20File%20Layout.md)** — the 'Setting profiles' bullet expanded with the community write-up: the multi-device NAS use case (one table collection serving pincab/laptop/mobile, each with its own `ProfileName` in `VPinballX.ini`), the `<table file><ProfileName>.ini` override naming (e.g. `... v1.1.3MyLaptop.ini`) ignored by devices with a different/blank profile, and the note that `ProfileName` is **not exposed in the LiveUI** (hand-edit only); feature reference [vpinball PR #4000](https://github.com/vpinball/vpinball/pull/4000) ([raw/ExternalWikis/dekay-vpinball-wiki/repo/File-Layout.md](https://github.com/dekay/vpinball-wiki/wiki/File-Layout))
- **Updated [Unofficial Visual Pinball Wiki](sources/Unofficial%20Visual%20Pinball%20Wiki.md)** — Key Facts entry for the 2026-12-01 profiles write-up; page count unchanged (50 `.md` files)
- No conflicts raised: the secondary write-up matches the Primary FileLayout.md priority rule and the `-Ini`/`-TableIni` command-line options
- Stable this run: VPX docs (HEAD 50dce3d 2026-12-01, unchanged since the 2026-12-01 ingest), B2S (2026-02-14), DOF (2025-10-02), FlexDMD (2024-03-10), DMD-Extensions (HEAD 7d45643 2026-11-26 — CI-workflow hardening only, outside the fetched docs folders), pinscape-build-guide (2023-11-09), PUP (crawl refresh only), VPinballX-Starter (2026-09-23)
- No directives this run (no open PRs); no new-source proposals (dekay's PR #4000 reference is a code PR, not a documentation source)
## [2026-12-01] ingest | Visual Pinball X docs (Primary, upstream 2026-11-29 `42ab922` "macOS: remove main.mm, open table files through SDL drop events") — docs delta re-ingested (only collection moved since the 2026-11-30 snapshot: `README.md`, `docs/Changelog.txt`, `docs/Frontend.md`, `docs/README.md`; top-level doc count unchanged at 39, 78 with `img/`)

- **Updated [VPX Frontend](concepts/VPX%20Frontend.md)** — new 'Audio Media' subsection: the `(Audio)` / `(AudioLaunch)` slots accept `.mp3`/`.ogg`/`.opus`/`.wav`/`.flac`, played on the **backglass sound device** at the backglass volume scaled by `Frontend.TableAudioVolume`; `Frontend.TableAudio` loops the selected table's `(Audio)` once the selection is still (stopping on selection change, open menu, table launch), `Frontend.LaunchAudio` plays `(AudioLaunch)` once on launch; settings rows added for the three new `Frontend.*` keys; `Frontend.SetupDone` reworded (set when the startup wizard is **finished or dismissed with 'Don't ask again'**); startup-wizard lead-in on the settings table ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md))
- **Updated [Visual Pinball X](projects/Visual%20Pinball%20X.md)** — Late-2026 list gains the frontend audio media, the **InGameUI startup wizard** (display mode, physical displays, output layout, cabinet dimensions, table folders; existing setup offered as starting point, outputs on a disconnected display moved to a free one, re-runnable from settings), the **Win32 editor is now a pure editor** ('Select Table on Start/on Player Close' and 'Load on Start' removed; tables played from the mini frontend, an external frontend, or `-Play`; `-Minimized` + `-Play` still disables the pause menu, `-ExtMinimized` ignored), and FSAA bicubic downsampling; BGFX flavor bullets matched to the rewritten README (bgfx targets Vulkan/Metal/DX11-12/OpenGL-ES/WebGPU with DX9/GL deprecated; platforms incl. experimental Windows arm64 and WebAssembly browser builds) ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), [raw/VPX/repo/docs/README.md](https://github.com/vpinball/vpinball/blob/master/docs/README.md))
- **Updated [VPX VR Setup](concepts/VPX%20VR%20Setup.md)** — new 'Rendering in VR' note: supersampling (FSAA, bicubic downsampling) is now used in VR, **replacing the VR resolution factor** ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Updated [VPX Docs](sources/VPX%20Docs.md)** — refresh stamp 2026-12-01, 'Late-2026 Changes' re-ingest date + the 2026-11-29 wave entry (Frontend audio slots, SetupDone semantics, startup wizard, pure-editor CLI notes, FSAA-in-VR, `docs/README.md` index gaining the Frontend entry, README feature-list re-scope)
- Stable this run: B2S (upstream 2026-02-14), DOF (2025-10-02), FlexDMD (2024-03-10), DMD-Extensions (HEAD 7d45643 unchanged in the manifest; the 2026-11-24/26 wave is CI/native-library packaging — `build-nuget/check-natives.py`, macOS ad-hoc re-signing, `libserialport.so` shipping, ZeDMD serial/socket lib naming, Pixelcade serial-disconnect log downgrade — all outside the fetched docs folders, nothing to file), pinscape-build-guide (2023-11-09), PUP (80 pages, crawl refresh only), VPinballX-Starter (2026-09-23), vpxtool (README md5 unchanged)
- **Updated [index.md](index.md)** — VPX Frontend one-line summary now mentions the audio media slots
- No directives this run; no new-source proposals (VR streaming sources WiVRn/OXRSys, bgfx, PinMAME, libserum, libdmdutil, VPinFE, Pinscape Pico already carry open `source/<slug>` proposal branches)

## [2026-12-08] ingest | Unofficial Visual Pinball Wiki (dekay, secondary, upstream 2026-11-25 "Add serum dmd 32px tip") — 4 commits since the 2026-11-20 snapshot (11832f2 Serum HD disable tip, 0941d85 page rename, 3525483/f1c4d65 sidebar link updates)

- **Updated [Unofficial Visual Pinball Wiki](sources/Unofficial%20Visual%20Pinball%20Wiki.md)** — coverage row for the renamed page, page count unchanged (50 `.md` files), Serum HD and Troubleshooting entries
- **Updated [Altcolor](concepts/Altcolor.md)** — Serum 'HD' colorizations blur the real 128×32 dots; disable via the Serum Plugin settings in the F12 UI ('Disabled Sized' → 32px/64px height, save, toggle plugin Enable)
- **Updated [VPX Debugging](concepts/VPX%20Debugging.md)** — new first-line troubleshooting section (start from `vpinball.log`, DOF's `DirectOutput.log` in the `directoutputconfig` folder, delete a suspect `VPinballX.ini` after backup, reboot-after-updates + antivirus exclusions), font-fallback details (DMD → Liberation Sans, PUP fonts in `pupvideos/fonts/`, `Digital-7Italic-Italic.ttf` beside the `.vpx`), preinitialized `.nv` coins fix
- All citations repointed from `Table-Fixes-&-Performance-Optimizations.md` to **`Troubleshooting,-Table-Fixes-&-Performance-Optimizations.md`** (upstream rename 2026-11-25) across [VPX Debugging](concepts/VPX%20Debugging.md), [VPX VR Setup](concepts/VPX%20VR%20Setup.md), [VPX File Layout](concepts/VPX%20File%20Layout.md), [VPX Latency](concepts/VPX%20Latency.md) and the source page; no new conflicts raised (the Serum and troubleshooting tips do not contradict any Primary claim)

## [2026-12-08] ingest | VPX Docs (primary, upstream 2026-11-29 "Merge pull request #4438 from tomlabs/fixAudioAndBgr") — late-2026 vpinball docs wave re-ingested (167 commits since the 2026-11-20 snapshot: docs/Frontend.md added, Command Line.md / Hotkeys.txt / RegistryKeys.txt / Latency.md / Stereo.md / VR.md / Mobile.md / Lights.md / FileLayout.md / Build Differences.md / Accelerometer & Plunger guides / Changelog.txt rewritten, layoutGuideline.txt + vp10_issues.txt deleted)

- **Created [VPX Frontend](concepts/VPX%20Frontend.md)** — the 10.9.0 built-in mini frontend: table-folder catalog scan, media association, wheel navigation + wheel mode, filtering/sorting, jukebox mode, presentation & layout packs, theme images by aspect ratio, global/table setting reference, command-line options. Source: primary ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), added upstream 2026-11-24), cross-checked against [raw/VPX/repo/docs/Command Line.md](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md), [raw/VPX/repo/docs/RegistryKeys.txt](https://github.com/vpinball/vpinball/blob/master/docs/RegistryKeys.txt) and [raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)
- **Updated [Visual Pinball X](projects/Visual%20Pinball%20X.md)** — Command line fully rewritten (deprecated/ignored/removed switches, new `-WindowMode`/`-StereoMode`/`-VRMode`/`-VRDisplay`/`-Ini`/`-TableIni`/`-FontPath`, `-Pov*` family, `-g` fullscreen, frontend default, BGFX-only VR); new 'VPX Frontend' section; LiveUI section re-described as the remappable in-game menu with the full current key table (F12 UI, F10 stereo, F11 VR align, keypad nudge, Alt+Enter, Alt+PrintScreen); ball shadows default note; standalone-on-Windows build scope
- **Updated [VPX Docs](sources/VPX%20Docs.md)** — refreshed inventory (39 top-level / 78 total, Frontend.md added, deleted files removed), 'Late-2026 Changes' rewritten into the 10.9 feature wave (frontend, VR, rendering, input/sensor redesign, gameplay & app features, Windows editor, packaging), file-count staleness note, See Also
- **Updated [VPX Latency](concepts/VPX%20Latency.md)** — ball latency compensation is now automatic (no setting), synchronization / max-prerendered-frames pair (1-3, default 1; BGFX vertical sync; not in VR), 'Registry Keys' section replaced by the ini-only keys doc (RegistryKeys.txt rewrite)
- **Updated [VPX View Setup](concepts/VPX%20View%20Setup.md)**, **[VPX Stereo 3D](concepts/VPX%20Stereo%203D.md)** (real stereo only, F10 stereo-mode action, dynamic-desaturation setting + 6-step calibration), **[VPX Accelerometer Input](concepts/VPX%20Accelerometer%20Input.md)** and **[VPX Plunger Input](concepts/VPX%20Plunger%20Input.md)** (10.9.0 in-game sensor dialogs: sensor type, axes, units, live plot; the 10.8-era Keys-dialog checklists marked historic)
- **Updated [VPX VR Setup](concepts/VPX%20VR%20Setup.md)** — in-VR UI panel quad + controller pointing rules, native Quest passthrough, 'Color Keyed Passthrough' setting, VR enable path (`PlayerVR.AskToTurnOn = 0`, WiVRn/OXRSys ini path), OpenVR-in-OpenGL removal, part-group `reference_space` numbering
- **Updated [Open Pinball Device](concepts/Open%20Pinball%20Device.md)** — automatic default layout (+ `Input/Device.OpenPinDev.NoAutoLayout`), in-game action/button mapping, single-unit limitation replacing the old auto-combine model, mobile/web unavailability, Linux/macOS signature limitation
- **Updated [VPX File Layout](concepts/VPX%20File%20Layout.md)** (per-table `cache/<table file>/` subfolder, `autosave/`, `VPReg.ini`, `.info` `RunCount`, setting-profile ini priority), **[VPX Standalone](concepts/VPX%20Standalone.md)** (full mobile touch-zone map, touch overlay, no motion-sensor nudge, iOS 26.6 requirement), **[VPX Lights and Rendering](concepts/VPX%20Lights%20and%20Rendering.md)** (raytraced-ball 'Ball Shadows heuristic' default off, per-pixel raytraced balls, LED fade naming), **[VPX Debugging](concepts/VPX%20Debugging.md)** (in-game debugger/debug-ball actions)
- Stable this run: B2S (upstream 2025-12-08), DOF (2026-06-01), FlexDMD (2026-01-15), DMD-Extensions (2026-11-19; 3 upstream commits — Android ROM-list packaging, WebAssembly DMD server, pinup-sequence fixes — touch no VPX-facing docs), pinscape-build-guide (2025-10-16), PUP (crawl md5 unchanged, 80 pages), VPinballX-Starter (2026-09-18, 0 commits since 2026-11-20), vpxtool (README md5 unchanged)
- No new-source proposals this run (nothing in the delta needs an unregistered collection)

## [2026-11-21] lint | PUP fingerprint change assessed: page count unchanged (80), latest upstream page edit 2026-10-05 predates the 2026-11-04 full recrawl — crawl-timestamp noise, no content delta, nothing ingested; link scan on edited pages clean (no spaces in targets, no %20 in labels)

## [2026-11-21] update | VPX VR Setup: 10.9.0 Beta scope note; space references section rewritten (2 spaces), LockFeetToGround removal, desktop-window/OpenXR-Linux notes; dekay source-page VR-platform conflict note reinforced by Linux OpenXR changelog
## [2026-11-21] ingest | Unofficial Visual Pinball Wiki (dekay, secondary, upstream 2026-11-19 "VPX optimization is built in now") — Table-Fixes & Performance-Optimizations tip: VPX 10.9 dev adds the built-in 'Audit & Fix' re-encode optimizer (corroborates Primary changelog; vpxtool optimize stays the 10.8.0-compatible community path) → source page Key Facts + Visual Pinball X citation; page count unchanged (50)
## [2026-11-21] ingest | Visual Pinball X docs (Primary, upstream 2026-11-20 d430cf0) — dev stream renumbered **10.8.1 → 10.9.0** (changelog header "VP 10.9.0", Build Differences dates BGFX at 10.9.0, "Upgrading Table 10.8.1.md" renamed Upgrading Table 10.9.0.md, "10.9.0 Beta" footers); VR.md space-reference model revised 4→2 (Room + Playfield, cabinet folded in; PlayerVR.LockFeetToGround removed → feet-unlock option + controller-measured lockbar; desktop-window VR display modes; OpenXR on Linux); changelog feature wave: 'Audit & Fix' optimizer (WebP/EXR/Opus re-encode), texture compression default w/ per-table GPU-format disk cache, analytically raytraced balls + motion blur, AgX tonemapper match, Nuance/Lottes CRT filtering, FAAA, MT-renderer MSAA, haptic audio output, VPinMAME DIP/volume in InGameUI, LiveEditor tool/IDE additions, cross-instance clipboard, gate/spinner ball-contact + Physics Profile 10.9 fixes → filed in Visual Pinball X (Late-2026 + Upgrading 10.9.0), VPX VR Setup, sources/VPX Docs; top-level docs file count unchanged (40)
## [2026-11-14] ingest | Visual Pinball X docs (Primary, upstream 2026-11-13/14 Changelog.txt deltas) — per-table **Physics Profile** option (default 10.8; new tables 10.9) documented in the changelog: the 10.9 profile's gate model (trigger-zone collider tracking the actual moving wire/plate between angle limits, replacing static line segments) and exact sloped-quad ramp side walls (fixes ball escapes through steep-ramp dead zones and phantom hits under raised parts); filed into Visual Pinball X §Late-2026 Upstream Changes + sources/VPX Docs §Late-2026 Changes; docs/ file count unchanged (40)
- Unofficial Visual Pinball Wiki (dekay, secondary, upstream 2026-11-10..12) — Pinscape guide §Nudge & Plunger: **openpindev status rewritten as a dated timeline** (Pico `openpindev` in 10.8.1+ broken on Windows before 2026-07-24 and on Linux/Mac before 2026-11-09; fixed in newer builds, now **recommended over gamepad/xinput** for performance, superseding the vpinball #3303 "broken on Linux" warning; guide's JSON examples remain gamepad-based and are flagged in-source as needing an openpindev update); velocity-over-USB support confirmed for the **Arnoz Dudescab** (PinOne: leave velocity sensors unmapped); Sound.md §Volume Adjustment via the LiveUI expanded from TODO (per-source gain on the F12 LiveUI Audio Settings page); File-Layout.md in-source staleness flag for the new PinMAME `memmaps`/`gamedefs` folders. Filed into Pinscape Pico §Device Interfaces + §VPX LiveUI Settings, Open Pinball Device §Supported Devices (conflict entry re-dated), VPX Debugging §Table-Level Repair, VPX File Layout, source page Key Facts + Conflicts; PINPAD Discord-handle typo and `--max-image-size` wording clarification not filed (trivial); page count unchanged (50)
- DMD Extensions (Primary, upstream 2026-11-12 build-nuget/README.md) — new `LibDmd.Core.Unity` NuGet package (Windows + SDL display backends, Unity `System.IO.Ports.dll` shim under `unity/managed/`), `LibDmd.Core.Native.win-x64` payload widened (Serum/ZeDMD/USB support DLLs incl. `libserialport.dll`), `core-v*` publishes moved to NuGet Trusted Publishing; recorded in sources/DMD Extensions Docs.md as developer-facing packaging (no end-user feature change; project page untouched)
- Collections checked, no actionable doc changes: PUP (page list unchanged, 80 pages + index), DOF (HEAD 2025-10-02), B2S (HEAD 2026-02-14), FlexDMD (HEAD 2024-03-10), pinscape-build-guide (HEAD 2023-11-09), VPinballX-Starter (HEAD 2026-09-23), vpxtool README (md5 9ba29f98… unchanged); SSFImpactor Guide.pdf still absent from local staging (manual fetch)
- New-source proposals: none appended — the sources surfaced by this run (Pinscape Pico JSON config reference, PinMAME/VPinMAME, libserum, Arnoz Dudescab) are all already covered by existing `source/<slug>` proposal branches
## [2026-11-08] ingest | Unofficial Visual Pinball Wiki (dekay, secondary, upstream 2026-11-07 "Stuck on 10.8.0") — Baller Installer version pinning (bundles stable releases e.g. 10.8.0, does not track 10.8.1 dev builds), Windows.md in-source staleness flag (10.8.0-based), FAQ note that the 10.8.0 Windows build supports single-directory file layout only; filed into VPX File Layout §Legacy Global Layout, Visual Pinball X §Settings, source page Key Facts; page count unchanged (50)
- Collections checked, no actionable doc changes: VPX (commit 2026-11-07 "Fix bad AA factor creating visible seams" is renderer code-only, no docs/ delta; snapshot file counts match the source page), PUP (re-crawl page list unchanged, 80 pages + index; fingerprint drift only, newest upstream page save 2026-10-05), DOF, B2S, FlexDMD, DMD-Extensions, VPinballX-Starter, pinscape-build-guide, vpxtool README (md5 unchanged)

## [2026-11-06] create | References page: link-only external resources channel; first entry Virtual Pinball Spreadsheet (https://virtualpinballspreadsheet.github.io/), accepted from proposal #8 as linked reference without raw registration

## [2026-11-07] update | Unofficial Visual Pinball Wiki (dekay, secondary, upstream 2026-11-06 "No AI kthxbye") — provenance note added to the source page: upstream Contribution-Guidelines now bans AI-written contributions (collection is human-authored community experience); no filed-page content impact

## [2026-11-07] ingest | Unofficial Visual Pinball Wiki (dekay, secondary, upstream 2026-11-06 "Reorg plus new Sub & SSF Link") — 2 new pages (50 total): Sound.md (missing PinMAME table sound from split-set clone ROMs lacking sampled audio; parent-ROM / merged-zip / global-dir fixes; vpinball.log "SOUND WAS DISABLED" diagnosis) filed into VPX Debugging; Subs-and-SSF.md is an empty scaffold — recorded as not-citable in the source page, cross-linked from SSFImpactor

## [2026-11-07] ingest | VPX docs (Primary, upstream 2026-11-06 "VR: better positionning, UI, and docs") — docs/VR.md added: OpenXR 4-space-reference scene model, room/lockbar positioning parameter model + full PlayerVR.* settings reference, in-play view nudge / Align VR view / controller recentering, seated tilt & feet-to-ground, colorkeyed AR passthrough (10.8.1 Beta); filed into VPX VR Setup (primary sections), source page + index updated (40 top-level doc files)

## [2026-11-06] ingest | Unofficial Visual Pinball Wiki (dekay) — Pinscape guide Nudge & Plunger setup/settings split (upstream 2026-11-05)
- Pico LiveUI guidance extended in [Pinscape Pico](concepts/Pinscape%20Pico.md): Nudge Sensor Type (Cabinet Sensor vs Intent Sensor), Cabinet Weight visibility, 2 Gravity / 0.2048 m/s / 12.5 p.u/s sensor units, separate-axis rule, empty-dropdown = sensor unrecognized, graph-based swap verification
- Source page note added in [Unofficial Visual Pinball Wiki](sources/Unofficial%20Visual%20Pinball%20Wiki.md)
- Collections checked, no actionable doc changes: VPX (commit 2026-11-06 "Spatial audio: all emitters are mono points" is code-only, no docs/ delta), DOF, B2S, FlexDMD, DMD-Extensions, VPinballX-Starter, pinscape-build-guide, PUP

## [2026-11-04] update | Source removed: VPW Knowledge Base deregistered from pipeline; references stripped from 31 pages (14 edited, 17 VPW-derived concept pages deleted); source page deleted

## [2026-11-04] update | Nightly pipeline: new-source proposals — pi appends strict [NEW-SOURCE] lines to SOURCE-PROPOSALS.md (registry of accepted proposals, bootstrapped); nightly.sh 4b files ONE branch+PR per proposal (source/<slug>, no auto-merge, per-proposal accept/reject); metrics + manifest now track prop rc

## [2026-11-04] update | Favicon switched to the VPX editor ball icon (src/ui/win/res/ball.ico from vpinball master, multi-size 16-256px) — copied to wiki/assets/VPX Ball.ico; header wordmark logo kept

## [2026-11-04] ingest | VPinballX Starter (raw/VPinballX-Starter/) — new Primary source
- Registered collection: full clone depth 100 (commit history is source material) in update-raw.sh/.ps1, FETCH.md, manifest git_head, AGENTS.md tier+URL mapping
- Created [projects/VPinballX Starter.md]: version routing, ini reference, keyboard-state switching, pre/post cmd files, plus "Changelog — Commit Messages Not Yet in the Documentation" filing 13 upstream commits whose behavior the README never documented
- Created [sources/VPinballX Starter.md]; index updated

## [2026-11-04] ingest | vpxtool README (raw/vpxtool/) — new Primary source
- Registered collection: single-file README fetch in update-raw.sh/.ps1, FETCH.md, manifest fingerprint, AGENTS.md tier+URL mapping
- Created [projects/Vpxtool.md] usage page (CLI surface, selective extract, table packs, verify/audit, optimize flags incl. --opus, scores, frontend, TOML config, vpxz_excludes); Building section excluded per scope
- Created [sources/Vpxtool README.md]; linked from VPX Debugging, VPX Standalone, VPX Authoring Tools, VPX File Layout; index updated

## [2026-11-04] update | Site imagery: VPX logo as site header icon + favicon (gen-nav theme), hero logo on overview; diagrams added to VPX Latency, VPX View Setup, FlexDMD, VPX Lights and Rendering from raw VPX/FlexDMD docs (copied to wiki/assets/)

## [2026-11-04] lint | Site link fix: index.md AGENTS.md link retargeted to docs-root copy (mkdocs build); log.md historical links left exempt

## [2026-11-04] ingest | Unofficial Visual Pinball Wiki (dekay) — vpxtool optimize refresh
- Upstream HEAD c323972 (2026-11-03, "Correct vpxtool --mono flag"): Table-Fixes-&-Performance-Optimizations.md now documents `vpxtool optimize --mono --flac` (mono playfield audio is lossless-safe in VPX 10.8.1+; backglass stereo preserved) and `--max-image-size=768`
- Filed in concepts/VPX Debugging.md (§Table-Level Repair) and linked from concepts/VPX Standalone.md (§Community Tools); sources/Unofficial Visual Pinball Wiki.md Key Facts updated
- Supersedes the prior "no update needed" review note for this commit; index.md summaries unchanged

## [2026-11-04] lint | Link scan after nightly ingest
- Full scan of wiki (log.md exempt): 0 targets with literal spaces, 0 %20 in link labels, 0 local raw/ targets, 0 broken relative links — clean

## [2026-11-04] update | Nightly refresh sweep — collections reviewed, no change filed
- DOF (HEAD 2025-10-02), B2S wiki (HEAD 2026-02-14, predates ingest), FlexDMD (HEAD 2024-03-10), Pinscape Build Guide (HEAD 2023-11-09): no upstream movement since last ingest
- VPW Knowledge Base: HEAD 038f6fe (v3 re-extraction) already ingested 2026-11-01; structure verified (13 guides / 83+index tables / 5 references) — skipped
- Unofficial Visual Pinball Wiki (dekay): single commit since last ingest (c323972, correct vpxtool optimize --mono flag in Table-Fixes page); claim not filed on any wiki page — no update needed
- PUP mirror re-crawled (update-raw.sh --pup): content stable, page count 78 → 80; sources/PinUp Popper Docs.md and index.md counts updated

## [2026-11-04] ingest | DMD Extensions documentation (late-2026 refresh)
- Bundled libserum 2.8.2 (commit 9387c66), PinMameDevice DmdDevice.ini + PinballFX_IDs refresh (Jun 2026)
- Flagged: cross-platform LibDmd.Core / FSQ decoding / native packaging work is outside fetched docs folders — not filed as features
- Pages updated: sources/DMD Extensions Docs.md, projects/DMD Extensions.md

## [2026-11-04] update | Renamed concept VPX ScoreView Plugin → VPX Nixie Plugin (upstream rename, Oct 2026)
- Page rewritten with rename note + primary/secondary conflict note (.scv/ScoreView vs .nix/Nixie); fixed unclosed-paren citation link from old page
- Inbound links updated: index.md, overview.md, concepts/DMD.md, concepts/VPX File Layout.md, concepts/PuP Packs.md, sources/Unofficial Visual Pinball Wiki.md

## [2026-11-04] ingest | Visual Pinball X documentation (late-2026 10.8.1 stream refresh)
- Scope: upstream docs moved since 2026-04-09 ingest (clone is depth-1; upstream diff taken via GitHub API since 2026-04-12)
- New material filed: VPZ table pack format (preliminary), unified Mobile.md guide (App Store/Google Play/Quest), B2SLegacy plugin removal, Opus audio, ScoreView→Nixie rename (.nix layouts), VPinMAME system scripts 3.62 (spike1/tecnoplay/wpc_ph/p2k/pinheck/playbar; F4/F5/F6/F12 keys → in-game UI table options; cvpmTimer fixes), Wasm builds, VideoCap deprecation
- Pages updated: sources/VPX Docs.md (counts, 4 new file rows, Late-2026 Changes), projects/Visual Pinball X.md (new section), concepts/VPX File Layout.md (VPZ primary citation, .nix tree line), concepts/VPX Scripting.md (Opus, System Script Updates 3.62), concepts/VPX Scripting Patterns.md (cvpmTimer note on vpmTimer.Add stance)

## [2026-04-10] update | Link maintenance and schema cleanup

Validated and fixed wiki link consistency after content edits:
- Corrected raw source link paths in [sources/B2S Wiki.md](sources/B2S%20Wiki.md), [sources/DOF Documentation.md](sources/DOF%20Documentation.md), and [sources/VPX Docs.md](sources/VPX%20Docs.md) to use the correct `../../raw/...` relative base from `wiki/sources/`
- Updated [_schema.md](_schema.md) examples and guidance to clarify relative-path rules for raw links and to avoid lint false positives from example links
- Re-ran markdown link lint to verify no broken links and no unencoded-space filenames in internal links



## [2026-04-10] update | Replaced _schema.md with root AGENTS.md

Deleted `wiki/_schema.md`. Created `AGENTS.md` at repo root with improved visual layout, read-only `raw/` rule prominently stated, and tables for all conventions. Auto-loaded by GitHub Copilot as workspace instructions.

## [2026-04-10] ingest | FlexDMD documentation (5 files)

Ingested all files from `raw/FlexDMD/docs/`. Created:
- Project page: [FlexDMD](projects/FlexDMD.md)
- Source summary: [FlexDMD Docs](sources/FlexDMD%20Docs.md)
- Updated [index.md](index.md): added FlexDMD to Projects and Sources, fixed stale `_schema.md` Meta link to point to `AGENTS.md`

## [2026-04-09] create | Overview and index

Created [overview.md](overview.md) synthesizing the full virtual pinball ecosystem. Created [index.md](index.md) cataloging all 23 wiki pages. Created [_schema.md](_schema.md) defining wiki conventions.

## [2026-04-09] ingest | Visual Pinball X documentation (23 files)

Ingested all files from `raw/VPX/docs/`. Created:
- Project page: [Visual Pinball X](projects/Visual%20Pinball%20X.md)
- Concept pages: [VPX Scripting](concepts/VPX%20Scripting.md), [VPX View Setup](concepts/VPX%20View%20Setup.md), [VPX Lights and Rendering](concepts/VPX%20Lights%20and%20Rendering.md), [VPX Stereo 3D](concepts/VPX%20Stereo%203D.md), [Latency](concepts/Latency.md), [VPX Plunger Input](concepts/VPX%20Plunger%20Input.md), [VPX Accelerometer Input](concepts/VPX%20Accelerometer%20Input.md), [Open Pinball Device](concepts/Open%20Pinball%20Device.md)
- Source summary: [VPX Docs](sources/VPX%20Docs.md)

## [2026-04-09] ingest | DirectOutput Framework documentation (24 files)

Ingested all markdown files from `raw/DOF/Documentation/`. Created:
- Project page: [DirectOutput Framework](projects/DirectOutput%20Framework.md)
- Concept pages: [DOF Output Controllers](concepts/DOF%20Output%20Controllers.md), [Toys and Effects](concepts/Toys%20and%20Effects.md), [Table Configuration](concepts/Table%20Configuration.md)
- Source summary: [DOF Documentation](sources/DOF%20Documentation.md)

## [2026-04-09] ingest | B2S Backglass Server wiki (26 files)

Ingested all markdown files from `raw/B2S/b2s-backglass.wiki/`. Created:
- Project page: [B2S Backglass Server](projects/B2S%20Backglass%20Server.md)
- Concept pages: [Backglass](concepts/Backglass.md), [DMD](concepts/DMD.md), [Screen Configuration](concepts/Screen%20Configuration.md), [B2S Plugins](concepts/B2S%20Plugins.md), [Pincab Setup](concepts/Pincab%20Setup.md)
- Source summary: [B2S Wiki](sources/B2S%20Wiki.md)

## [2026-04-10] ingest | DMD Extensions documentation (6 files)

Ingested all files from `raw/DMD-Extensions/`. Created:
- Project page: [DMD Extensions](projects/DMD%20Extensions.md)
- Source summary: [DMD Extensions Docs](sources/DMD%20Extensions%20Docs.md)
- Updated [index.md](index.md): added DMD Extensions to Projects and Sources
- Updated [concepts/DMD.md](concepts/DMD.md): added DMD Extensions and FlexDMD to See Also
- Updated [projects/FlexDMD.md](projects/FlexDMD.md): linked DmdDevice.dll reference to DMD Extensions wiki page

## [2026-04-12] lint | Fixed %20 in link texts; added rule to AGENTS.md

Scanned all wiki markdown links. Found 16 links where `%20` appeared in the link text (label) instead of only in the path.
- Fixed 5 links in [sources/DOF Documentation.md](sources/DOF%20Documentation.md)
- Fixed 11 links in [sources/VPX Docs.md](sources/VPX%20Docs.md)

Updated [AGENTS.md](../AGENTS.md):
- Links section: added explicit rule — URL-encode paths, never URL-encode link text, with ✓/✗ examples
- Lint workflow: added step to check this rule on every lint pass

## [2026-04-12] update | Added canonical upstream URLs to all source summary pages

Read upstream URLs from raw shortcut files. Added `## Canonical Upstream` sections to:
- [sources/B2S Wiki.md](sources/B2S%20Wiki.md) → https://github.com/vpinball/b2s-backglass/wiki
- [sources/DOF Documentation.md](sources/DOF%20Documentation.md) → https://github.com/DirectOutput/DirectOutput/tree/master/Documentation
- [sources/VPX Docs.md](sources/VPX%20Docs.md) → https://github.com/vpinball/vpinball/tree/master/docs
- [sources/FlexDMD Docs.md](sources/FlexDMD%20Docs.md) → https://github.com/vbousquet/flexdmd/tree/master/docs

Created new source page:
- [sources/PinUp Popper Docs.md](sources/PinUp%20Popper%20Docs.md) → https://www.nailbuster.com/wikipinup/doku.php?id=start

Updated [index.md](index.md) to include PinUp Popper Docs.

## [2026-04-12] update | Restore URL-encoded raw link policy for Obsidian compatibility

Corrected link policy after validation in Obsidian:

- Reverted [AGENTS.md](../AGENTS.md) to require `%20` encoding for spaces in all link targets, including links into `raw/`
- Fixed broken VPX source link in [sources/VPX Docs.md](sources/VPX%20Docs.md): replaced missing `SharedMemoryAPI.txt` target with existing `CommandReference.txt`

## [2026-04-12] update | Clarify AGENTS link rules for local raw file paths

Updated [AGENTS.md](../AGENTS.md) link conventions to prevent broken local file links in source pages:

- Kept `%20` encoding requirement for wiki-internal links under `wiki/`
- Added explicit exception for local filesystem links under `raw/`: use literal spaces, not `%20`
- Updated examples and lint checklist to enforce this split rule

## [2026-04-12] update | Refresh wiki metadata after fresh raw snapshot run

Updated wiki pages to reflect the latest `update-raw.ps1` output:

- Refreshed source counts in [sources/B2S Wiki.md](sources/B2S%20Wiki.md), [sources/DOF Documentation.md](sources/DOF%20Documentation.md), [sources/VPX Docs.md](sources/VPX%20Docs.md), and [sources/PinUp Popper Docs.md](sources/PinUp%20Popper%20Docs.md)
- Updated [index.md](index.md) source summaries to match current snapshot counts (B2S 31, DOF 25, VPX 37, PinUp 78)
- Updated [overview.md](overview.md) Raw Sources section from three collections to six current collections

## [2026-04-12] update | Add PinUp Popper HTML mirroring to update-raw.ps1

Extended `update-raw.ps1` to mirror the public PinUp Popper DokuWiki into local HTML snapshots without adding external dependencies:

- Added a bounded crawler that follows internal `doku.php?id=` links and stores pages under `raw/PUP/site/`
- Wrote a local page manifest at `raw/PUP/site/site-index.json`
- Updated `.gitignore` to exclude generated PinUp snapshots
- Updated [sources/PinUp Popper Docs.md](sources/PinUp%20Popper%20Docs.md) and [overview.md](overview.md) to describe the new local snapshot flow

## [2026-04-12] update | Point wiki source links at downloaded raw snapshots

Switched wiki references for downloaded documentation back to local `raw/` content after running `update-raw.ps1`:

- Updated source summaries to link their file tables to the downloaded snapshots instead of GitHub:
  - [sources/B2S Wiki.md](sources/B2S%20Wiki.md)
  - [sources/DOF Documentation.md](sources/DOF%20Documentation.md)
  - [sources/FlexDMD Docs.md](sources/FlexDMD%20Docs.md)
  - [sources/VPX Docs.md](sources/VPX%20Docs.md)
  - [sources/DMD Extensions Docs.md](sources/DMD%20Extensions%20Docs.md)
- Updated the FlexDMD architecture diagram embeds to use the downloaded local asset in:
  - [overview.md](overview.md)
  - [concepts/DMD.md](concepts/DMD.md)
  - [projects/FlexDMD.md](projects/FlexDMD.md)
  - [projects/DMD Extensions.md](projects/DMD%20Extensions.md)
- Left PinUp Popper and other true external references unchanged because they are not downloaded by `update-raw.ps1`

## [2026-04-12] lint | Replaced all broken raw/ links; added update-raw.ps1

Raw source content had been deleted (only .url shortcut files remained). Fixed all broken links:

- Created `update-raw.ps1` at repo root: sparse-clones upstream repos into `raw/` (depth 1, blobs deferred)
  - B2S wiki → `raw/B2S/b2s-backglass.wiki/` (full clone, wiki is tiny)
  - DOF → `raw/DOF/repo/Documentation/` (sparse, cone mode)
  - FlexDMD → `raw/FlexDMD/repo/docs/` (sparse, cone mode)
  - VPX → `raw/VPX/repo/docs/` (sparse, cone mode)
  - DMD Extensions → `raw/DMD-Extensions/repo/` (sparse, no-cone mode)
- Updated `.gitignore`: added all 5 clone target directories
- Fixed 4 broken `architecture.svg` embeds in `wiki/concepts/DMD.md`, `wiki/projects/FlexDMD.md`, `wiki/projects/DMD Extensions.md`, `wiki/overview.md` → now use `https://raw.githubusercontent.com/vbousquet/flexdmd/master/docs/media/architecture.svg`
- Rewrote source file tables in all 5 source pages to use GitHub upstream URLs instead of local raw/ paths:
  - [sources/B2S Wiki.md](sources/B2S%20Wiki.md) — 27 entries → GitHub wiki page URLs
  - [sources/DOF Documentation.md](sources/DOF%20Documentation.md) — 25 entries → GitHub blob URLs
  - [sources/VPX Docs.md](sources/VPX%20Docs.md) — 23 entries → GitHub blob URLs
  - [sources/FlexDMD Docs.md](sources/FlexDMD%20Docs.md) — 5 entries → GitHub blob URLs
  - [sources/DMD Extensions Docs.md](sources/DMD%20Extensions%20Docs.md) — 6 entries → GitHub blob URLs; added Canonical Upstream section; corrected file count (5→6)

## [2026-04-12] update | Rename concept to DOF Table Configuration

Clarified DOF-specific terminology by renaming the generic concept title:

- Renamed concept page from `Table Configuration` to [DOF Table Configuration](concepts/DOF%20Table%20Configuration.md)
- Updated cross-links in [index.md](index.md), [overview.md](overview.md), [projects/DirectOutput Framework.md](projects/DirectOutput%20Framework.md), [sources/DOF Documentation.md](sources/DOF%20Documentation.md), and related concept pages
- Updated [AGENTS.md](../AGENTS.md) with a naming rule requiring scoped titles for project-specific concepts (example: `DOF Table Configuration`)

## [2026-04-12] update | Scope concept names by subsystem

Applied subsystem-scoped naming to avoid ambiguous concept titles:

- Renamed [concepts/Toys and Effects.md](concepts/Toys%20and%20Effects.md) to [concepts/DOF Toys and Effects.md](concepts/DOF%20Toys%20and%20Effects.md)
- Renamed [concepts/Latency.md](concepts/Latency.md) to [concepts/VPX Latency.md](concepts/VPX%20Latency.md)
- Updated inbound links across [index.md](index.md), [overview.md](overview.md), project pages, source pages, and related concept pages
- Updated [projects/Visual Pinball X.md](projects/Visual%20Pinball%20X.md) section heading from `Latency` to `VPX Latency`
- Updated [AGENTS.md](../AGENTS.md) page-structure guidance with scoped-title rule and examples (`DOF ...`, `VPX ...`, `B2S ...`)

## [2026-04-12] update | Apply scoped concept titles across wiki

Expanded subsystem-scoped naming beyond initial examples and updated cross-links:

- Renamed concepts to scoped titles:
  - `Accelerometer Input` → [VPX Accelerometer Input](concepts/VPX%20Accelerometer%20Input.md)
  - `Plunger Input` → [VPX Plunger Input](concepts/VPX%20Plunger%20Input.md)
  - `View Setup` → [VPX View Setup](concepts/VPX%20View%20Setup.md)
  - `Lights and Rendering` → [VPX Lights and Rendering](concepts/VPX%20Lights%20and%20Rendering.md)
  - `Stereo 3D` → [VPX Stereo 3D](concepts/VPX%20Stereo%203D.md)
  - `Output Controllers` → [DOF Output Controllers](concepts/DOF%20Output%20Controllers.md)
  - `Plugins` → [B2S Plugins](concepts/B2S%20Plugins.md)
- Updated all inbound links in wiki project/concept/source/index/overview pages to the new filenames
- Updated [projects/Visual Pinball X.md](projects/Visual%20Pinball%20X.md) section headings to `VPX View Setup`, `VPX Lights and Rendering`, and `VPX Stereo 3D`
- Updated [AGENTS.md](../AGENTS.md) concept list and naming rule language to enforce scoped prefixes for ambiguous project-scoped concepts

## [2026-04-12] update | Link root README.md files from raw sources

Added proper links to README.md files at the root level of raw source repositories:

- [DOF Documentation](sources/DOF%20Documentation.md): Added [README.md](../../raw/DOF/repo/README.md) to source files table (26 files total, updated from 25)
- Verified other root-level READMEs are properly linked:
  - DMD Extensions: Linked via [README.md](../../raw/DMD-Extensions/repo/README.md) in [DMD Extensions Docs](sources/DMD%20Extensions%20Docs.md) ✓
  - VPX: Linked via [README.md](../../raw/VPX/repo/docs/README.md) in [VPX Docs](sources/VPX%20Docs.md) ✓
  - FlexDMD: Linked via [README.md](../../raw/FlexDMD/repo/docs/README.md) in [FlexDMD Docs](sources/FlexDMD%20Docs.md) ✓
  - B2S: Uses wiki snapshot source, no root README ✓

## [2026-04-13] update | Ingest Pinscape Build Guide and repair stale scoped links

Added Pinscape coverage for the newly mirrored `raw/pinscape-build-guide/repo/book/` source collection and fixed stale concept links left behind by earlier scoped renames:

- Created [Pinscape Controller](projects/Pinscape%20Controller.md) as a new project page covering KL25Z-based inputs, plunger support, nudging, and output control
- Created [Pinscape Build Guide](sources/Pinscape%20Build%20Guide.md) as a new source summary for the 133-file AsciiDoc cabinet-building guide
- Updated [index.md](index.md) and [overview.md](overview.md) to include Pinscape as a first-class project/source and raised raw source coverage from six to seven collections
- Updated [Pincab Setup](concepts/Pincab%20Setup.md), [VPX Plunger Input](concepts/VPX%20Plunger%20Input.md), [VPX Accelerometer Input](concepts/VPX%20Accelerometer%20Input.md), [Open Pinball Device](concepts/Open%20Pinball%20Device.md), and [DOF Output Controllers](concepts/DOF%20Output%20Controllers.md) to connect existing cabinet/input concepts to the Pinscape source material
- Repaired stale internal links in concept pages that still pointed at pre-rename filenames such as `View Setup.md`, `Output Controllers.md`, `Stereo 3D.md`, and `Accelerometer Input.md`

## [2026-11-01] ingest | SSFImpactor Guide (1 PDF)

Ingested `raw/SSFImpactor Guide.pdf` (Rev 1.1, March 2019), the user guide for the SSFImpactor software force-feedback controller:

- Created [SSFImpactor](projects/SSFImpactor.md) as a new project page: software LEDWiz-alike DOF controller, 15 fixed output ports, Cabinet.xml `<SSFImpactController>` tuning, BASS audio routing, LedWizEquivalent integration, reference cabinet
- Created [SSFImpactor Guide](sources/SSFImpactor%20Guide.md) source summary with key facts and quotes
- Updated [DOF Output Controllers](concepts/DOF%20Output%20Controllers.md) with SSFImpactor as the software controller (table row + section)
- Updated [DOF Toys and Effects](concepts/DOF%20Toys%20and%20Effects.md) with the canonical LedWizEquivalent mapping example
- Updated [DirectOutput Framework](projects/DirectOutput%20Framework.md): SSFImpactor ships in DOF R3++ Grand Unified Edition
- Updated [Pincab Setup](concepts/Pincab%20Setup.md) Hardware Feedback and Audio sections (exciters, SSF routing warning)
- Updated [index.md](index.md) and [overview.md](overview.md); raw source collections raised from seven to eight
- Open question: guide is community-distributed (SSF Facebook group / VPinball forum); no canonical upstream URL recorded. Related to Pinscape-hosted DOF installer — cross-referenced from Pinscape Controller's resources site mention

## [2026-11-01] lint | Link scan after SSFImpactor ingest

Scanned all wiki markdown links for missing targets, unencoded spaces in targets, and `%20` in link text.

- Fixed broken raw link in [DMD Extensions](projects/DMD%20Extensions.md): PinballFX_IDs reference was missing the `repo/` path segment
- Remaining 11 findings are all inside historical [log.md](log.md) entries (pre-rename filenames, superseded `_schema.md`, raw README links recorded at 2026-04-12 depths); left untouched per the append-only rule
- No unencoded spaces; no `%20` in link texts

## [2026-11-01] ingest | Unofficial Visual Pinball Wiki (48 files, secondary source)

Ingested `raw/dekay-vpinball-wiki/` (mirror of the Unofficial Visual Pinball Wiki, github.com/dekay/vpinball-wiki) — the first **secondary-priority** collection: primary sources win conflicts; disagreements are recorded as `⚠️ CONFLICT (secondary source)` notes.

- Created [Unofficial Visual Pinball Wiki](sources/Unofficial%20Visual%20Pinball%20Wiki.md) source page with the Secondary-priority callout, coverage table, key facts, and open-conflicts list
- Created 11 new pages from the extraction sweep:
  - [VPX File Layout](concepts/VPX%20File%20Layout.md) — per-table 10.8.1 layout, three-part structure, `.vpx`/`.vpz`/`.vpxz`, companion-file search priority, legacy Baller-era notes
  - [Altcolor](concepts/Altcolor.md) — PAL/patched-ROM/VNI/PAC/Serum format ladder, `.crz`→`.cromc` auto-migration
  - [DOF Addressable LEDs](concepts/DOF%20Addressable%20LEDs.md) — Wemos/Teensy controllers, wiring, ini files, HD/SD matrices, cross-platform serial quirks
  - [VPX Standalone](concepts/VPX%20Standalone.md) — cross-platform architecture (POLE, Wine-vbscript, BGFX, SDL3), input mapping, mobile specifics, Batocera
  - [PinUp Player](projects/PinUp%20Player.md) — pack file anatomy, screen IDs, SendMSG mt:301 API, standalone gaps
  - [PuP Packs](concepts/PuP%20Packs.md) — installation mechanics, dated reconciliation of "do not work" vs Rev 4837+ VR-table display injection
  - [VPinFE](projects/VPinFE.md) — cross-platform frontend, VPS-ID matching workflow, Linux window-title integration
  - [Pinscape Pico](concepts/Pinscape%20Pico.md) — gamepad/xInput/OPD interfaces, canonical 10.8.1 mapping table, KL25Z notes
  - [VPX Debugging](concepts/VPX%20Debugging.md) — git bisect, debug builds, Renderdoc, crash-report protocol, NVRAM/font repairs
  - [VPX ScoreView Plugin](concepts/VPX%20ScoreView%20Plugin.md) — activation, form factors, `.scv` layout format
  - [VPX VR Setup](concepts/VPX%20VR%20Setup.md) — per-table VR rooms, OpenComposite, ASW disable, ROM chores
- Swept existing pages with conflict notes and additions: [Visual Pinball X](projects/Visual%20Pinball%20X.md) (DX9 go-to, Standalone scope, ini-vs-registry era), [VPX Stereo 3D](concepts/VPX%20Stereo%203D.md) (VR OpenXR dated snapshot), [VPX Latency](concepts/VPX%20Latency.md) (VisualLatencyCorrection default, SyncMode/BGFX 0-1, registry-era framing), [Open Pinball Device](concepts/Open%20Pinball%20Device.md) (Pico OPD broken Linux #3303), [VPX Plunger Input](concepts/VPX%20Plunger%20Input.md) (`plunger.z0`, #4055 workaround), [VPX Accelerometer Input](concepts/VPX%20Accelerometer%20Input.md) (rx/ry-vs-x/y axis conventions), [Pinscape Controller](projects/Pinscape%20Controller.md) (USB-C KL25Z no accelerometer, 10 s disconnect reboot), [DirectOutput Framework](projects/DirectOutput%20Framework.md) (built-in 10.8.1 DOF plugin + config paths, GlobalConfig dual spelling, per-device ini numbering), [DOF Output Controllers](concepts/DOF%20Output%20Controllers.md) (Vroonsh 2100-LED fork, Art-Net ESP8266 note, ini-numbering table), [DMD](concepts/DMD.md) (LED-grid vs plasma claim, 8-alpha/7-DMD display profiles, unlit-color recipes), [Screen Configuration](concepts/Screen%20Configuration.md) (Linux window-rule scope note)
- Cross-linked [Pincab Setup](concepts/Pincab%20Setup.md) and [overview.md](overview.md); raw source collections raised from eight to nine
- [index.md](index.md) updated with 11 concept/project entries plus the source entry marked `(secondary source)`
- Notes: five raw filenames use U+2010 hyphens (DOF, PAC, PAL-4-Colors, PINPAD, Standalone-VR) — plain-text citations use the exact characters; Vroonsh 2100-LED and `.pak` claims verified present/absent against raw before filing

## [2026-11-01] lint | Link scan after dekay wiki ingest

Scanned all wiki markdown links for missing targets, unencoded spaces in targets, and `%20` in link text.

- Fixed 4 project-page links in [PinUp Player](projects/PinUp%20Player.md) missing the `../concepts/` prefix (`Pincab Setup.md`, `PuP Packs.md` ×3)
- Remaining 11 findings are the same historical [log.md](log.md) entries previously allowed (pre-rename filenames, superseded `_schema.md`, raw README links recorded at 2026-04-12 depths); untouched per the append-only rule
- No unencoded spaces; no `%20` in link texts; plain-text raw citations use the exact U+2010 filenames where applicable

## [2026-11-01] ingest | VPW Knowledge Base (108 extractions, secondary source)

Ingested `raw/vpw-wiki/` (Virtual Pinball Workshop Discord knowledge base, https://vpw-wiki.skirmishofwit.com/, knowledge extracted Mar 2026) — second **secondary-priority** collection; focus is **table authoring**.

- Created [VPW Knowledge Base](sources/VPW%20Knowledge%20Base.md) source page with the Secondary-priority callout, full 83-table catalog (tables are case studies; guides are the knowledge tier), and errata (index count drift 81/88 vs real 83/108; theatre-of-magic mislabel; superseded cirqus-voltaire trigger margin)
- Created 17 new concept pages from the 13 guides + 5 references: VPX 3D Art Pipeline, VPX Authoring Best Practices, VPX Authoring Tools, VPX Example Table, VPX Game Rules Design, VPX GI and Flashers, VPX Insert Lighting, VPX Light State Controller, VPX Physics Tuning, VPX Playfield Scanning, VPX Scripting Patterns, VPX Software Setup, VPX Table Build Workflow, VPX Table Troubleshooting, VPX Transparent Elements, VPX VR Authoring, Fleep Sound Packages
- Swept facts into existing pages: Visual Pinball X, VPX Scripting, VPX Lights and Rendering, VPX Standalone (gBOT→GetBalls ~95% standalone segfaults; FlexDMD `On Error Resume Next` guard), FlexDMD (new §Script Detection and Portability), VPX Latency (KL25Z ~20ms vs PS/2 hack 5–8ms, 16.7ms frame floor, sosramp, PinAffinity), VPX View Setup (POV conflict note; Anti Ball Stretch aspect-ratio tip), Pincab Setup (DOF `DOFPulse` solenoid safety, 10.8.1 native tilt, analog plunger seat bug), VPX VR Setup (`VRRoom` 0/1/2 stutter isolation)
- Updated [index.md](index.md) (all new pages, VPW source entry marked `(secondary source)`), [overview.md](overview.md) (ten collections, authoring section), and `AGENTS.md` (raw layout, Source Citation convention with the upstream-URL mapping table, log.md exemption)

## [2026-11-01] lint | Upstream link conversion scan

Converted every wiki citation of a `raw/` snapshot into a markdown link to its **upstream URL** (raw/ is local staging, never committed), then scanned all links.

- 113 markdown links and ~150 plain-text `(raw/...)` citations retargeted across all wiki pages via an idempotent script; mapping verified against `update-raw.ps1` (B2S/VPX/DOF/FlexDMD/DMD-Extensions GitHub repos, pinscape `main`-branch `.adoc` book, nailbuster wiki, mjrnet.org, dekay GitHub wiki, vpw-wiki.skirmishofwit.com)
- Fixed 5 double-wrapped links (doubled `\[...](url)](url)` wrappers) in VPX File Layout, VPX Stereo 3D, Visual Pinball X; added a dedupe guard to the conversion script
- Spot-checked live: dekay U+2010 page URL (`PAL-%E2%80%90-4-Colors`) and VPW guide URL resolve correctly
- Extended the lint script with a **local-raw-link** check (log.md exempt); full scan: 0 violations, 0 unencoded spaces, 0 `%20` in link texts, 0 placeholder targets, no orphan pages
- Remaining 11 findings are the same historical [log.md](log.md) entries previously allowed; untouched per the append-only rule

## [2026-11-03] query | PUP videos in VPX 10.8.1 with the legacy file structure

Answered how PUP videos configure under 10.8.1 with the old global (Baller-era) layout: PinUp Player's global `C:\PinUpSystem\PuPVideos\<rom>` pack folder (unaffected by the layout change), the beside-`.vpx` search resolving to a global `C:\pinball\tables\pupvideos\`, option `.bat` files, the B2S-plugin/Freezy integration stack, directb2s 6-character prefix conflicts, and per-pack `PinUPPlayer.ini` overrides.

- Sources: raw/PUP/site/puppack_troubleshoot.html, pinup_player_tables.html, pinup_pack_layout.html, pup_capture.html ([wikipinup](https://www.nailbuster.com/wikipinup/doku.php?id=start)); dekay PUP-Packs.md / File-Layout.md
- Filed as new §Placement in the Legacy (Baller-Era) Layout in [PuP Packs](concepts/PuP%20Packs.md); cross-linked from [VPX File Layout](concepts/VPX%20File%20Layout.md) §Legacy Global Layout

## [2026-11-03] update | FETCH.md fit-check after ExternalWikis restructure

Verified every `raw/**/FETCH.md` against actual staging content after dekay-vpinball-wiki and vpw-wiki moved to `raw/ExternalWikis/<name>/repo/`; fixed all drift:

- **Scripts**: `update-raw.ps1` + `update-raw.sh` dekay/vpw clone targets, DESCRIPTION, and final path lists retargeted to the new `raw/ExternalWikis/...` locations (ps1 tokenizes clean; sh `bash -n` clean)
- **FETCH.md fixes**: ExternalWikis clone/refresh commands updated to new paths; vpw tables count 83→84 (incl. index.md); DOF `Documentation` count ~25→~102 files; VPX docs count ~37→~78 files; FlexDMD docs clarified as 4 `.md` + svg + 2 PNGs; PUP page examples corrected to real filenames (79 html, not ~78; `popper.html`/`pinup_display.html` do not exist); root FETCH.md folder rows moved under `ExternalWikis/` plus an SSFImpactor provenance note (file currently absent from staging)
- **Verified matching**: B2S 31 pages, dekay 48 `.md`, pinscape 133 `.adoc` = 133 `.md`, DMD-Extensions README + LibDmd + PinMameDevice + Console/Server + ProPinballBridge, vpw manifest (108 extractions, 3136 nuggets, 2026-02-12)
- **AGENTS.md**: raw layout tree, Source Priority rows, conflict-note example, citation example, and upstream URL mapping rows updated to the new paths
- **Wiki sweep**: 134 citation-label replacements across 44 pages (`raw/dekay-vpinball-wiki/` → `raw/ExternalWikis/dekay-vpinball-wiki/repo/`, `raw/vpw-wiki/` → `raw/ExternalWikis/vpw-wiki/repo/`); log.md exempt (append-only); lint re-run clean

## [2026-11-03] update | raw/ framing clarified in AGENTS.md + raw/FETCH.md

Per user: `raw/` mainly holds the **official documentation of each tool's vendor/author** (Primary tier); `raw/ExternalWikis/` holds the **two external community wikis used to fill gaps** (Secondary tier). Framing added to the AGENTS.md raw-layout tree and the root `raw/FETCH.md` intro; no content or tier rules changed (consistent with the existing Source Priority table).

