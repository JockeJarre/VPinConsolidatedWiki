# VPX Frontend

The **mini frontend** is the lightweight table wheel VPX starts by default (no command-line arguments), running inside the player as a session on an empty table. It scans table folders, presents tables with their media, launches them, and is themed through YAML layout files (draw sequences) with per-aspect-ratio variants.

> Source: Primary — the official frontend doc ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), added upstream 2026-11-24, VPX 10.9.0 Beta). For the standalone third-party frontend see [VPinFE](../projects/VPinFE.md); for the PinUp media frontend see [PinUp Player](../projects/PinUp%20Player.md).

## Overview

- Started by **default**: launching VPX without any command line option opens the frontend ([raw/VPX/repo/docs/Command Line.md](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md))
- Runs in the player, so it uses the same renderer, input, and plugin infrastructure as a playing table
- Gamepad, cabinet, touch, keyboard, and (on XR builds) VR friendly
- Table folders are listed in `Frontend.TableFolders` (semicolon-separated roots, scanned recursively) for `.vpx` tables, `.vpz` packs, and VPZ folder packs

## Catalog and Scanning

A private scan cache, `table-catalog.cache` in the preferences folder, keeps large collections responsive ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md)):

- Startup shows the previous scan snapshot first, then an asynchronous scan publishes newly discovered tables in batches, reusing unchanged sidecar/media details via filesystem stamps
- The catalog is reconciled at the end of each scan so deleted/moved tables disappear; the cached catalog is never treated as authoritative (launch/edit actions validate that the table still exists, stale media fail gracefully, metadata is reread before write-back)
- Table folders are watched while the frontend runs (with a low-frequency fallback where OS notifications are unavailable), debounced and rescanned incrementally
- Completed scans maintain **per-table texture caches** under the scanned folders: stale cache folders can be discarded, and retention can be limited to the most recently played tables. Only folders holding nothing but VPX cache files (`used_textures.xml`, `last_played`, `textures/`) are removed — see [VPX File Layout](VPX%20File%20Layout.md)

## Media

Media types are **open-ended**: every `(Type) name.ext` file found in a `medias` folder defines a media slot, looked up **case-insensitively**; frontends may add their own custom types ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), upstream 2026-12-03). Types whose names begin with `Audio` are sound media, all other types use image or video files.

Each non-audio `medias` slot accepts a still image (`.png`, `.jpg`, `.webp`, …), an animated image (`.apng`, or a `.png` carrying APNG chunks), or a video (`.mp4`, `.mkv`, `.webm`, `.avi`, `.mov`, `.mpg`, `.mpeg`, `.m4v`, `.f4v`, `.wmv`, `.flv`). Videos and animated images are decoded by the shared media service (FFmpeg runtime libraries, lazily loaded on Windows) and loop **muted**:

- `(Wheel) table.mp4` animates the wheel cell, `(Backglass)` video plays in the preview pane and on the cabinet backglass window, a `(ScoreView)` video plays on the cabinet's score view window, etc.
- When a media type has both a still and an animated file, the animated one wins
- Decoding starts when media becomes visible and pauses when it scrolls out of view; unused sessions are closed
- The frontend lists every table in the mapped folder **whatever the layout**, but shows no playfield/wheel media for a table that has not adopted the per-table `medias` folder: the media search cannot be redirected elsewhere and honors no alternate naming conventions, per the community transition guide (2026-12-05). The frontend can **capture its own media** — see §Media capture below ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), upstream 2026-12-07; also reported in the community transition guide ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install), 2026-12-05) — see [VPX 10.8 to 10.9 Migration](VPX%2010.8%20to%2010.9%20Migration.md))
- Media naming conventions (`(Playfield)`, `(Backglass)`, `(Topper)`, `(GameInfo)`) are part of the file layout — see [VPX File Layout](VPX%20File%20Layout.md)

### Audio Media

Any type beginning with `Audio` — conventionally the `(Audio)` and `(AudioLaunch)` slots — accepts an **audio file** (`.mp3`, `.ogg`, `.opus`, `.wav`, `.flac`), played on the **backglass sound device** at the backglass volume scaled by `Frontend.TableAudioVolume` ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), upstream 2026-11-29):

- With `Frontend.TableAudio` (default enabled), the selected table's `(Audio)` media **loops** once the selection has been still for a moment; it stops when the selection changes, while a menu is open, and when a table is launched
- With `Frontend.LaunchAudio` (default enabled), the `(AudioLaunch)` media plays **once** when a table is launched
- Theme layouts can also author their own sounds (upstream 2026-12-10): a `media` element whose source is an audio file (`.mp3`, `.ogg`, `.opus`, `.wav`, `.flac`) plays through the same backglass output at the configured table audio volume — playback starts when an active element resolves to a sound (e.g. a navigation sound effect triggered on `nav-left`/`nav-right`), restarts on each start trigger, and plays once rather than looping; the dedicated `(Audio)` / `(AudioLaunch)` table medias keep their independent playback behavior above

See [Backglass](Backglass.md) for the backglass display/audio device.

## Media Capture

The frontend can capture a table's medias by running it in attract mode — added upstream 2026-12-07 ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md)):

- **'Capture media'** in the table menu or in the media manager captures the **selected table**; **'Capture all missing medias'** in the frontend settings' **'Media capture'** section captures, for **every table of the catalog**, the enabled displays that do not yet have a media of their type (any format) — the entry shows the number of captures and an estimated duration (startup wait + capture length; table loading and encoding come on top)
- Each **enabled display** (playfield, backglass, score view, topper) gives a video (**H.264**, `.f4v`) or a **still image** (`.webp`), depending on `Frontend.CaptureMode`, written to the table's `medias` folder (created if needed) as `(Playfield) table.f4v`, `(Backglass) table.f4v`, `(ScoreView) table.f4v`, `(Topper) table.f4v` (`.webp` for stills), **replacing** an existing file of the same name. A display on which the table renders nothing (e.g. no backglass) is skipped
- The table is loaded and runs its attract mode **without sound, VR or stereo**, with its outputs rendered in **hidden windows** (desktop) or **offscreen** (mobile and single-screen platforms), while a progress screen is shown. Recording starts after `Frontend.CaptureStartupWait` seconds of **simulated** attract mode, and videos end after `Frontend.CaptureVideoLength` seconds, or **earlier when a loop of the attract mode is detected**. The **'Exit Game'** action cancels the capture (and the rest of a batch); the frontend then shows the new medias
- Under the hood this is the `-CaptureAttract spec.json` **JSON capture specification** of the command line ("this is what the frontend media capture uses") — see the CLI reference on [Visual Pinball X](../projects/Visual%20Pinball%20X.md) ([raw/VPX/repo/docs/Command Line.md](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md), upstream 2026-12-07)

## Navigation and the Table View

The table wheel is the base view: navigate with flipper buttons, UI navigation actions, arrow keys, or drag/tap on touch. Holding a direction scrolls continuously with ramping speed. The selected position is stored in `Frontend.LastTable`, so restarting returns to the same table.

The in-game UI chrome (the same top tab bar, category rail, and bottom hint bar as the pause menu of a play session) opens over the wheel via the in-game UI toggle or Confirm, landing on the **Table** view; selecting **Games** closes it back to the wheel. Escape steps out of modals, then quits like **Quit**. The launch ball button plays the selected table directly.

Top bar: **Games** (catalog) · **Table** (actions on the selection) · **Settings** (engine settings, incl. the frontend theme page) · **Plugins** · **About** · **Quit**.

Table view actions: **Play**, **Edit in live editor**, **Table Info** (edit the `.info` metadata — title, description, manufacturer, year, authors — plus user fields rating, favorite, tags), **Manage Media** (list discovered media, deletion confirmed by a second press, files shared by loose tables of a folder are flagged), **Rescan tables**, and **Enter VR / Exit VR** on XR builds with a headset detected.

## Filtering and Sorting

The **Table Navigation** page (end of the Table section, after Manage Media) drives the wheel live and persists across sessions ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md)):

- **Filter** (`Frontend.NavFilter`): none (default), favorites only, by tag, by manufacturer, or by decade; the value (`Frontend.NavFilterValue`) is picked from values present in the catalog (deduplicated case-insensitively), the decade stored as its start year (e.g. `1990`). A non-matching filter shows an empty wheel; because metadata loads progressively, newly scanned tables can appear a moment after startup
- **Sort** (`Frontend.NavSort`): title (default), year, manufacturer, last played, or play count, ascending or descending (`Frontend.NavSortAscending`); last-played/play-count use the engine play statistics, never-played tables order lowest, ties fall back to title
- The magna-button jump generalizes to the active sort key: letter groups for title, value groups (same year / manufacturer / play date / play count) for the others

## Jukebox Mode

An attract mode for the base wheel. It starts after `Frontend.JukeboxIdleDelay` seconds (default 120, `0` disables) without meaningful input, when at least two tables in the filtered view carry displayable media; it never starts while a menu is open or a table is loading.

- Advances every `Frontend.JukeboxTablePeriod` seconds (default 10) through a shuffled order, so no table repeats before the others have been shown; only rotation of the wheel selection — tables are never launched or edited
- Only tables with media shown in the theme regions (playfield, backglass, instruction card) are visited; media-less tables are skipped
- While active, the theme layout is filtered through its explicit **`attract` annotations**: only elements authored with `attract: true` are drawn (upstream 2026-12-10 — the bundled themes show the table medias but hide table information, filename, wheel and wheel-guide overlay, so no wheel art is decoded or prefetched; a theme may keep its wheel visible by opting in; a theme without attract annotations draws no layout elements); the final selection is written back to `Frontend.LastTable`
- The first meaningful input only exits the mode (mouse/VR-pointer movement does not count as input); `Frontend.JukeboxHideOverlays` (default on) hides theme overlays and the input hint bar during the mode

## Presentations

Layout is chosen from `Player.BGSet` and the display ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md)):

| Presentation | Layout |
|--------------|--------|
| **Cabinet** (`Player.BGSet` = cabinet) | Frontend in the playfield window; the selected table's media broadcast to backglass/score/topper through the ancillary renderer used by plugins — see [Backglass](Backglass.md) |
| **Desktop** | Playfield media center, backglass media top left, table info top right, wheel at the bottom |
| **Full Single Screen / mobile** (FSS or portrait display) | Backglass media above the projected playfield media, wheel at the bottom, touch-drag navigation |
| **XR** (OpenXR builds) | A VR toggle at the center of the wheel screen; *Enter VR* (or the stereo selection action) restarts the frontend inside the headset as a head-locked quad layer, so the whole UI is available in VR. Playing a table from the XR frontend stays in VR — see [VPX VR Setup](VPX%20VR%20Setup.md) |

Ancillary outputs configured as **embedded in the playfield** are not composited while browsing the frontend, since the frontend owns the playfield window. They remain configurable from the display settings — where a test card previews their area — and become active when playing a table; separate ancillary windows keep showing their media while browsing (upstream 2026-12-17) ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md)).

## Themes

A theme is a folder holding a **`layout.yaml` description file** (with per-aspect-ratio variants such as `layout-21x9.yaml`, `layout-9x16.yaml`) plus the media and font files it references ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), reworked upstream 2026-12-03: the layouts became **YAML draw sequences**).

Elements are listed **in draw order** (later elements on top) and positioned on a normalized design canvas: coordinates are fractions of the canvas with a top-left origin, the canvas aspect ratio is the one encoded in the file-name suffix (the exact display aspect for the unsuffixed `layout.yaml` fallback), and the canvas is fit on the display height and center-cropped on width. There is **no implicit backdrop**: a blurred background is authored as a media element like the other graphics, usually as the first element (upstream 2026-12-08).

| Element | Purpose | Key fields |
|---|---|---|
| `media` | Still/animated image, video or **sound** (upstream 2026-12-10) drawn in its rectangle (audio medias have no visual representation and may omit it) | `rect` `[x, y, w, h]` (required for visual medias); `source` `theme-file:filename` or `table-type:typename` (any catalog media type — `Playfield`, `Backglass`, `ScoreView`, `GameHelp`, `Wheel`, `Logo` (upstream 2026-12-10), or a custom type; playfield media falls back to the backglass); `fit` (upstream 2026-12-08): `contain` (default — whole media visible, letterboxed, centered) or `cover` (fills the rectangle, cropping the overflow); `blur` (upstream 2026-12-08): draws a **GPU-blurred** variant of the media for backdrop effects (default off — a blurred `Backglass` falls back to the playfield when the table has none, matching the frontend backdrop behavior); `rotation` degrees or `auto` (turns landscape playfield media 90° in a portrait rectangle); `start-trigger`/`stop-trigger` out of `show`, `none`, `nav-left`, `nav-right`, `nav-cat-left`, `nav-cat-right` (animated media restart on a start trigger and freeze while hidden; audio medias likewise restart from the beginning, pause while hidden, and play once rather than looping; default `show`/`none`) |
| `text` | Markdown text with `{placeholder}` substitution of table info | `rect`, `markdown`; `font` (theme `.ttf`/`.otf`, `builtin:regular`/`builtin:bold`, size as a fraction of canvas height); `color`, `background` (plain RGBA rectangle), `padding`; role style overrides `emphasis`, `strong`, `h1`–`h3`, `link` (`file`, `scale`, `color`, `separator`, `underline`) |
| `wheel` | The table wheel: unframed media cells sliding along a band | `rect`; `band` = `[x, y1, y2]` control points (bottom-left origin, y up) giving each cell's lower/upper edges, linearly interpolated (a curved band raises the centered cell); optional: `orientation` `horizontal` (default) or `vertical` (cells slide top to bottom, control points `[y, x1, x2]` with a top-left origin, cell height bounded by the cell spacing and scaled up where the band is wider than its narrowest control point), `rotation` + `pivot` (**spoke layout**: each cell turned `rotation` degrees per step away from the selection around a hub at horizontal position `pivot` — negative values left of the rectangle — at the band-center height; the selected cell stays level), `cells` (1–31 cells span the band, default 7), `unselected-alpha` (0–1 opacity of unselected cells, default 1) |
| `list` | Vertical scrolling list of table titles, selection highlighted, rows clickable | `rect`, `font` |
| `hint-bar` | The standard bottom input hint bar, drawn full width at the display's bottom edge when the draw sequence reaches the item (upstream 2026-12-22) | no `rect`; omitting the item hides the bar |

- Text placeholders: `{title}`, `{manufacturer}`, `{year}`, `{description}` (added upstream 2026-12-07), `{authors}`, `{playcount}`, `{runtime}`, `{last-played}`, `{rating}`, `{table-filename}`; **conditional blocks** `{#year} ({year}){/year}` emit their content only when the value exists (nestable; `year`/`playcount`/`rating` count as empty when zero, `runtime` when no play time was recorded). **Media availability** may also drive conditional blocks (upstream 2026-12-10): `{#media:Logo}…{/media:Logo}` emits when the selected table has that media, `{#no-media:Logo}…{/no-media:Logo}` when it does not. **Markdown images** may reference theme or table media (`![label](theme-file:filename)`, `![label](table-type:typename)`, upstream 2026-12-10) — scaled to the available text width preserving aspect ratio, their height part of the markdown flow (e.g. `{#media:Logo}![Logo](table-type:Logo)\n{/media:Logo}` inserts the table logo only when it exists). Unknown plain placeholders are left unchanged, unknown conditional keys count as empty, no automatic punctuation/whitespace cleanup is done. Text always aligns top-left of its padded rectangle; backgrounds are plain rectangles (no rounding/border). Default role scales: emphasis/strong/link 1, H1/H2/H3 ≈20/13, 18/13, 15/13, H1/H2 separators on, H3 off, link underlines on
- Media files accept the still formats plus animated media (`.mp4`, `.apng`, …), looping like table media; **audio files** (`.mp3`, `.ogg`, `.opus`, `.wav`, `.flac`, upstream 2026-12-10) play through the backglass output at the configured table audio volume, without looping — see §Audio Media
- All element types accept the optional boolean **`attract`** field (upstream 2026-12-10): during jukebox attract mode only elements authored with `attract: true` are drawn (elements omitting it or set `false` are hidden) — attract visibility is explicit in the theme rather than implied by the element type; a wheel is hidden unless it opts in, and themes without attract annotations draw no layout elements in jukebox mode
- `wheel-empty-AR.<img|video>` remains the placeholder drawn for tables with no wheel media, with the table name overlaid
- With several aspect-ratio variants, the **nearest** one is used, preferring the wider variant on ties (upstream 2026-12-08; previously the closest variant at least as wide as the display, falling back to the widest)

- ⚠️ CONFLICT (upstream doc vs upstream changelog, **resolved 2026-12-07**): the 10.9.0 feature bullet in [raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt) long described themable layouts as **color-keyed layout-map images** (aspect-ratio variant images plus optional under/overlay) while [raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md) documented the **YAML `layout.yaml` draw sequences** above (the changelog feature list lagged the 2026-12-03 theme rework). The 2026-12-07 changelog revision rewrote the bullet to describe the YAML documents (draw sequence of media, markdown text with table placeholders, wheel band, scrolling list), aligning both docs — the YAML scheme above stands. The color-keyed image scheme it replaced (green playfield / blue backglass / cyan instruction card / yellow info pane / red wheel bounds zone map) is documented in the 2026-11-24/29 frontend docs ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), upstream 2026-11-29)
- Themes are discovered in the application `assets/frontend` folder (shipping the bundled `base` and `vertical-carousel` themes — the latter added upstream 2026-12-08) and in every `Frontend.ThemeFolders` root; the active theme is `Frontend.Theme`, and an **empty or unknown value picks the `base` theme** (the first theme found when there is no `base`), both managed from *Settings > Frontend Settings* (the 2026-12-08 changelog describes themes as **selected per display**). If no usable theme is found, a default layout matching the presentation is generated

## Settings Reference

The frontend is reached through the **startup wizard** (in-game UI, proposed on start until it is finished or dismissed with 'Don't ask again' — `Frontend.SetupDone`): display mode, physical displays, output layout, cabinet dimensions and table folders, with an existing setup offered as the starting point and outputs assigned to a disconnected display moved to a free one; it can be re-run from the settings ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-11-29; see [Screen Configuration](Screen%20Configuration.md)).

| Setting | Description |
|---------|-------------|
| `Frontend.TableFolders` | Semicolon-separated root folders scanned recursively for tables |
| `Frontend.SetupDone` | Set when the startup wizard is **finished or dismissed with 'Don't ask again'**: it is not auto-opened anymore |
| `Frontend.DisplaySignature` | Reserved, currently unused |
| `Frontend.Theme` / `Frontend.ThemeFolders` | Active theme name (empty or unknown = the `base` theme) / folders scanned for theme subfolders |
| `Frontend.CacheDiscardStale` | Delete per-table cache folders whose table is gone (default enabled) |
| `Frontend.TextureCacheLimit` | Keep texture caches for None, 1, 2, 5, 10, 25, 50, or Unlimited (default) most-recently-played tables |
| `Frontend.JukeboxIdleDelay` / `Frontend.JukeboxTablePeriod` | Idle seconds before jukebox mode / seconds per table |
| `Frontend.JukeboxHideOverlays` | Hide overlays and the hint bar during jukebox mode (default enabled) |
| `Frontend.TableAudio` / `Frontend.LaunchAudio` | Play the selected table's `(Audio)` media while browsing / the `(AudioLaunch)` media when launching (both default enabled) |
| `Frontend.TableAudioVolume` | Volume of the table audio medias, in percent of the backglass volume (default 100) |
| `Frontend.NavFilter` / `Frontend.NavFilterValue` | Filter type (0 none, 1 favorites, 2 tag, 3 manufacturer, 4 year) and its value |
| `Frontend.NavSort` / `Frontend.NavSortAscending` | Sort key (0 title, 1 year, 2 manufacturer, 3 last played, 4 play count) and order |
| `Frontend.CaptureMode` | Type of captured medias: 0 = video (default), 1 = still image |
| `Frontend.CaptureStartupWait` / `Frontend.CaptureVideoLength` | Seconds of simulated attract mode before the capture starts (0–300, default 30) / maximum video length in seconds (1–300, default 30; attract loop detection may make it shorter) |
| `Frontend.CaptureVideoFPS` / `Frontend.CaptureVideoCRF` / `Frontend.CaptureVideoPreset` | Frames per second (1–120, default 30) / x264 constant rate factor (0–51, default 20: lower = higher quality, larger files) / x264 preset (0 = ultrafast to 8 = veryslow, default 5 = medium: slower compresses better) |
| `Frontend.CapturePlayfieldViewMode` | Playfield view mode of the captures: 0 = system play mode, 1 = desktop, 2 = cabinet (**default**), 3 = full single screen (upstream 2026-12-22 revision: 0 was 'table default' and cabinet was not marked as the default) |
| `Frontend.CapturePlayfieldEnabled` | Capture the playfield (default enabled) |
| `Frontend.CaptureBackglassEnabled` / `Frontend.CaptureScoreViewEnabled` / `Frontend.CaptureTopperEnabled` | Capture the backglass, the score view, the topper (all default disabled) |
| `Frontend.Capture[Display]Width` / `Frontend.Capture[Display]Height` | Capture size in pixels of each display (Playfield, Backglass, ScoreView, Topper); 0 = the current output size (default) |
| `Frontend.LastTable` | Remembered wheel selection |

## Command Line

The frontend starts when no command is given; `-LiveEdit` starts the live editor and `-Edit` the table editor (the Win32 editor on Windows editor builds, the live editor elsewhere) — see [Visual Pinball X](../projects/Visual%20Pinball%20X.md) ([raw/VPX/repo/docs/Command Line.md](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md)).

## See Also

- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — the engine embedding the frontend
- [VPX File Layout](VPX%20File%20Layout.md) — `.info` metadata, `medias/` naming, per-table cache folders
- [VPX Standalone](VPX%20Standalone.md) — player-only builds where the frontend is the main UI
- [VPinFE](../projects/VPinFE.md) — the standalone cross-platform frontend
- [Backglass](Backglass.md) · [Screen Configuration](Screen%20Configuration.md) — multi-display layout
- [VPX VR Setup](VPX%20VR%20Setup.md) — the XR frontend presentation
- [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md) — consolidated 10.8/10.9 split
