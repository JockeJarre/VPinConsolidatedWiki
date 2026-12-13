# VPX File Layout

File organization for [Visual Pinball X](../projects/Visual%20Pinball%20X.md): where the application, configuration, and table data live on each platform, and how companion files are discovered. The **per-table, self-contained layout** was introduced during the 10.8.1 development cycle and supersedes the legacy global folders of the Baller era.

> Source: community wiki (secondary). Core layout claims match the official upstream File Layout doc; where community pages disagree with each other, this page follows the newest collection page (File-Layout.md).

## Three-Part Structure

VPinball data splits into three parts, each with a platform-specific location ([raw/ExternalWikis/dekay-vpinball-wiki/repo/File-Layout.md](https://github.com/dekay/vpinball-wiki/wiki/File-Layout), §VPinball's Structure):

| Part | Windows | macOS | Linux | Android / Meta Quest | iOS |
|------|---------|-------|-------|----------------------|-----|
| Application | `C:\Program Files\...` | `/Applications/VPinballX_BGFX.app/` | distro-dependent | system app folder | system app folder |
| Config + log | `%APPDATA%\VPinballX\<version>` | `~/Library/Application Support/VPinballX/<version>` | `~/.local/share/VPinballX/<version>` | `/data/data/org.vpinball.vpinball_bgfx/files/<version>` | app Documents dir |
| Tables | user choice (often Documents) | user choice | user choice | `/data/data/org.vpinball.vpinball_bgfx/files/` | app Documents dir |

- Since VPX 10.8.1, configuration lives in a **subdirectory per minor version** (e.g. `10.8`), so multiple minor versions coexist without settings conflicts
- The config directory can be relocated with the `-PrefPath [path]` command-line option; most frontends support passing it
- The configuration folder holds `VPinballX.ini`, `vpinball.log`, and the `directoutputconfig/` subdirectory for all [DOF](../projects/DirectOutput%20Framework.md) files
- The `~/.config/VPinball` and `~/vpinball` paths quoted by older community pages ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Backing-Up.md](https://github.com/dekay/vpinball-wiki/wiki/Backing-Up) are **stale** — superseded by the XDG path above

## Settings Model: INI, not Registry

`VPinballX.ini` replaced the Windows Registry as the settings store. The ini model enables per-table overrides, third-party editing, custom ini files on the command line, and identical settings across all platforms ([raw/ExternalWikis/dekay-vpinball-wiki/repo/File-Layout.md](https://github.com/dekay/vpinball-wiki/wiki/File-Layout), §The VPinballX.ini Settings File). As of 10.8, **Windows uses the ini file too** — registry-era advice (regsvr32, registry edits) in the community FAQ/Windows pages is VP9-legacy.

- ⚠️ CONFLICT (secondary source): global registry-key settings storage and DLL re-registration guidance
  ([raw/ExternalWikis/dekay-vpinball-wiki/repo/FAQ.md](https://github.com/dekay/vpinball-wiki/wiki/FAQ), Windows.md) — Primary: ini-file model ([raw/VPX docs](https://github.com/vpinball/vpinball/tree/master/docs)); scoped as legacy

Settings can be adjusted in-game via **F12 LiveUI**; saving asks whether to store as global preferences or as a per-table override.

## Table File Formats

- **`.vpx`** — the original format, a Windows Compound Binary Format file; non-Windows platforms load it via the **POLE** structured-storage library (see [VPX Standalone](VPX%20Standalone.md))
- **`.vpz`** — open zip-based alternative holding the full table and assets in editable formats (JSON documents + scene assets), meant for diffing and DCC interoperability; can also run unzipped; the full spec is in the official docs ([raw/VPX/repo/docs/VPZ File Format.md](https://github.com/vpinball/vpinball/blob/master/docs/VPZ%20File%20Format.md)), marked preliminary/not yet production-ready
- **`.vpxz`** — zip archive of table **plus ROMs, scripts, and all assets**; mobile-only transfer convenience (ROMs must stay zipped inside)
- Conversions between formats: **[vpxtool](../projects/Vpxtool.md)** (francisdb)

## Companion File Search Priority

Companion files are resolved in three steps ([raw/ExternalWikis/dekay-vpinball-wiki/repo/File-Layout.md](https://github.com/dekay/vpinball-wiki/wiki/File-Layout), §Table Folder Organization):

1. Next to the table file, named after the **table file**
2. Next to the table file, named after the **containing folder**
3. In a component-specific legacy folder

Game-driven content (DMD colorizations, PuP videos) is bound to a controller id of the form `namespace::gameId` (e.g. `pinmame::afm_113`). Plugins search `base/namespace/gameId/…` first, then `base/gameId/…` — e.g. `serum/pinmame/afm_113/` before `serum/afm_113/`. The legacy `pinmame/altcolor/` folder is inherently pinmame-scoped and only searched for `pinmame::` games.

## Per-Table Folder Tree

```
Table Name (Manufacturer Year)/
├── Table Name.vpx                 <= the table
├── Table Name.ini                 <= per-table settings override
├── Table Name.vbs                 <= external script override (wins over embedded script)
├── Table Name.directb2s           <= backglass file, shared across table versions
├── Table Name.nix                 <= Nixie plugin layout file (see VPX Nixie Plugin; historically .scv)
├── Table Name.info                <= frontend metadata, not read by VPX
├── altsound/                      <= AltSound plugin audio
├── autosave/                      <= Windows editor autosaves of the table
├── cache/                         <= VPX cache, one subfolder per table file
├── medias/                        <= frontend media (mp4/apng)
├── music/                         <= files loaded by the PlayMusic script command
├── pinmame/
│   ├── roms/                      <= per-table ROM (zip, name = cGameName)
│   ├── nvram/                     <= per-table NVRAM
│   ├── cfg/                       <= PinMAME config files
│   ├── altcolor/                  <= legacy pinmame-scoped DMD colorization
│   └── altsound/                  <= pinmame-scoped alt sound
├── pupvideos/                     <= PinUp Player videos (see PuP Packs)
├── scripts/                       <= extra scripts, searched with the core script folder
├── serum/<rom>/                   <= Serum DMD colorization, file `<rom>.cROMc` (tree entry switched from `.crz` upstream 2026-12-13; see Altcolor)
├── vni/<rom>/                     <= PAL+VNI colorization (see Altcolor)
├── Table Name.UltraDMD/           <= FlexDMD/UltraDMD content (folder name set in the table script)
└── user/                          <= script-saved values (VPReg.ini; a legacy VPReg.stg is still read)
```

(File-Layout.md, §Table Folder Organization; layout tree also mirrored in Serum-Plugin.md / VNI-Plugin.md)

- Basenames of `.ini` / `.vbs` / `.vpx` must match **exactly** (case and special characters) to associate; ROM filenames lowercase on disk (`TAF_L7` → `taf_l7.zip`) ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Optimizations-For-iOS-Etc.md](https://github.com/dekay/vpinball-wiki/wiki/Optimizations-For-iOS-Etc), §Scenario 2)
- ROM name comes from `Const cGameName` in the table script, or from `vpinball.log` after a failed load
- A legacy file layout is still supported for migration ease but **discouraged**; upstream may drop it
- The community layout page is flagged in-source (2026-11-11) as **not yet updated for the new PinMAME `memmaps`/`gamedefs` folders** — expect per-table `pinmame/` subfolders beyond the tree above on recent builds ([raw/ExternalWikis/dekay-vpinball-wiki/repo/File-Layout.md](https://github.com/dekay/vpinball-wiki/wiki/File-Layout))

## 10.9.0 Layout Details (Primary)

From the official layout doc ([raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md), updated upstream 2026-11-27/28):

- **`cache/` holds one subfolder per table file** (named after the *file*, not the table title, so read-only tables keep their cache), containing the compressed textures, `used_textures.xml`, and the `last_played` usage stamp. The frontend's scan maintains these caches: stale folders can be discarded and retention can be limited to the most recently played tables; only folders holding nothing but VPX cache files are removed — see [VPX Frontend](VPX%20Frontend.md)
- **`autosave/`** stores Windows-editor autosaves of the table
- **`user/VPReg.ini`** is the script-saved-values store; a legacy `VPReg.stg` is still read if present
- The `.info` metadata file's VPX section counts plays as **`RunCount`** (older docs called it `StartCount`), alongside `Version`, `LastRun`, and cumulative `RunTime` — these statistics drive the frontend's 'last played' / 'play count' sorts
- **Setting profiles**: if a profile name is set (`Global/ProfileName`), `<table name><profile>.ini` — then `<folder name><profile>.ini` — takes priority over the default table override file. The community layout page documents the multi-device use case (2026-12-01): a table collection on a NAS serving several devices (pincab, laptop, mobile) gives each device its own `ProfileName` in `VPinballX.ini`, so each device's per-table override — e.g. `AC-DC LUCI Premium VR (Stern 2013) v1.1.3MyLaptop.ini` for `ProfileName = MyLaptop` — is ignored by the others; `ProfileName` is **not exposed in the LiveUI** and must be hand-edited in `VPinballX.ini` ([raw/ExternalWikis/dekay-vpinball-wiki/repo/File-Layout.md](https://github.com/dekay/vpinball-wiki/wiki/File-Layout), §Profiles; feature reference: [vpinball PR #4000](https://github.com/vpinball/vpinball/pull/4000))
- **Table alias files move per table**: the per-table tree carries `pinmame/alias.txt` ([raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md)). The community transition guide reports that 10.9 **does not read the legacy global `VPinMAME\VPMAlias.txt`** — not even when the PinMAME plugin is pointed at the legacy folder — and prefers one `alias.txt` per table holding that table's single line; as a stopgap the whole legacy file can be copied to `alias.txt` beside it, since extra lines are tolerated ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install), 2026-12-05; the official layout doc lists `alias.txt` in the per-table `pinmame/` folder without documenting a legacy fallback) — see [VPX 10.8 to 10.9 Migration](VPX%2010.8%20to%2010.9%20Migration.md)
- **`user/` must sit next to the tables in a legacy layout**: the same guide reports that 10.9 honors most legacy file locations but **will not read the old global `Visual Pinball\user` folder**, so it has to be copied alongside the table files ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)) — consistent with the official layout doc, which places script-saved values in the per-table `user/` folder ([raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md))
- Global and table override ini files can also be specified on the command line (`-Ini`, `-TableIni`) — see [Visual Pinball X](../projects/Visual%20Pinball%20X.md)

### Media Type Conventions (zero-install deployment)

The official layout doc's zero-install deployment guidelines keep the `medias/` folder naming scheme `(Type) name.ext` but made the type set **open-ended**: any non-empty type name defines a media slot, looked up case-insensitively, and frontends may use additional custom types for their own purposes. Types beginning with `Audio` are treated as audio media; all other types use image or video files ([raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md), upstream 2026-12-03).

Common type conventions listed by the doc:

| Type | Use |
|---|---|
| `(Playfield)`, `(Backglass)`, `(ScoreView)`, `(Topper)`, `(Other)`, `(RealDMD)`, `(RealColorDMD)` | media for the corresponding display |
| `(Wheel)`, `(GameHelp)`, `(GameInfo)`, `(Loading)`, `(Logo)` | wheel image, rule card, game flyer, loading video, title logo (upstream 2026-12-10) |
| Types beginning with `Audio` — conventionally `(Audio)`, `(AudioLaunch)` | audio when showing / launching |

The display media types can also be **generated automatically**: the built-in frontend captures a table in attract mode and writes `(Playfield)` / `(Backglass)` / `(ScoreView)` / `(Topper)` videos (`.f4v`) or stills (`.webp`) into the table's `medias` folder — see [VPX Frontend](VPX%20Frontend.md) §Media capture ([raw/VPX/repo/docs/Frontend.md](https://github.com/vpinball/vpinball/blob/master/docs/Frontend.md), upstream 2026-12-07)

- ⚠️ CONFLICT (list delta, observation only): the display-media list in [raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md) as of 2026-12-03 names `(ScoreView)` and no longer names `(DMD)` / `(FullDMD)`, which the 2026-11-27/28 revision of the same file listed among the display media types. The current list is presented as *common conventions* with open-ended custom types, so this is read as the list being rescoped (DMD media are handled through the DMD displays — see [DMD](DMD.md)), not as a feature removal ([raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md), both revisions)
- A `.info` JSON sidecar distributed with the table acts as the frontend database (an `Info` field of static file/folder info plus a user/frontend `User` field), so a newly added table needs no extra frontend setup and several frontends (e.g. one for VR, one for desktop) can share the same data — see [VPX Frontend](VPX%20Frontend.md)

## Legacy Global Layout (Baller Era)

Before 10.8.1, the ecosystem used one global folder tree — `Tables\`, `B2S Tables\`, `VPinMAME\roms\`, a shared config folder — typically owned by the **Baller** installer ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Windows.md](https://github.com/dekay/vpinball-wiki/wiki/Windows), Windows-Baller-Installer.md).

- Baller bundles **stable pinned releases** (e.g. 10.8.0) and does not track development builds like 10.8.1 — check the Baller docs for the version it installs; Baller-managed installs therefore stay on the legacy-layout-era engine until upgraded ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Windows-Baller-Installer.md](https://github.com/dekay/vpinball-wiki/wiki/Windows-Baller-Installer))
- The 10.8.0 Windows build supports **all files within a single directory only** — the per-table layout above requires 10.8.1+; the Standalone build is more flexible ([raw/ExternalWikis/dekay-vpinball-wiki/repo/FAQ.md](https://github.com/dekay/vpinball-wiki/wiki/FAQ))

- PUP media in this layout resolves to a single global `Tables\pupvideos\<romname>\` folder (every `.vpx` shares the tables folder); PinUp Player's native global `C:\PinUpSystem\PuPVideos\` folder is independent of the VPX layout change — see [PuP Packs](PuP%20Packs.md), §Placement in the Legacy (Baller-Era) Layout

Community **migration tools** copy a legacy-layout table and all of its companion files into a compliant per-table folder (after which the loose `.b2s`/`.ini`/`.res` files can be removed): **Major Frenchy's VPX Merging Tool** (drag-and-drop, can strip `.vbs` from `.vpx`, copies/renames Popper media) and **PinballX Database Manager** (PinballX/PinballY cabinet manager with a copy-to-new-structure feature) ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install), 2026-12-05) — see [VPX 10.8 to 10.9 Migration](VPX%2010.8%20to%2010.9%20Migration.md)

- ⚠️ CONFLICT (secondary source): global `VPinMAME\roms\` placement ("Where do I put ROMs?")
  ([raw/ExternalWikis/dekay-vpinball-wiki/repo/FAQ.md](https://github.com/dekay/vpinball-wiki/wiki/FAQ) — Primary: per-table `pinmame/roms/` layout ([raw/ExternalWikis/dekay-vpinball-wiki/repo/File-Layout.md](https://github.com/dekay/vpinball-wiki/wiki/File-Layout), mirroring the official upstream File Layout doc, which the community page itself defers to)

## Mobile File Management

All mobile platforms ship a **built-in web server** (off by default) for uploading tables and editing extracted files from a browser on the same network. Android imports tables into UUID folders (not directly browsable); iOS exposes the Documents folder via the Files app and Finder ([raw/ExternalWikis/dekay-vpinball-wiki/repo/File-Layout.md](https://github.com/dekay/vpinball-wiki/wiki/File-Layout), §File Management on Mobile Platforms). See [VPX Standalone](VPX%20Standalone.md) for mobile specifics.

## See Also

- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — the engine these files belong to
- [VPX Standalone](VPX%20Standalone.md) — cross-platform builds and their paths
- [Altcolor](Altcolor.md) — serum/ and vni/ colorization placement
- [PuP Packs](PuP%20Packs.md) — pupvideos/ media packs
- [VPX Nixie Plugin](VPX%20Nixie%20Plugin.md) — .nix layout files (formerly .scv)
- [VPX Frontend](VPX%20Frontend.md) — `medias/`, `.info` metadata, and texture-cache maintenance
- [Pincab Setup](Pincab%20Setup.md) — cabinet-wide installation ordering
- [VPX 10.8 to 10.9 Migration](VPX%2010.8%20to%2010.9%20Migration.md) — keeping the legacy layout, alias/`user` edge cases, migration tools
- [Unofficial Visual Pinball Wiki](../sources/Unofficial%20Visual%20Pinball%20Wiki.md) — source collection (secondary)
- [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md) — consolidated 10.8/10.9 split
