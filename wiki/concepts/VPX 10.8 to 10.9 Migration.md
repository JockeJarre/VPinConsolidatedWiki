# VPX 10.8 to 10.9 Migration

Practical, player-side steps for moving an existing working **VPinball 10.8** installation to the **10.9** development stream — installation, the setup wizard, plugins, displays, input, and file-layout choices. Filed from the community wiki's dedicated transition guide (secondary source); for the feature-level 10.8/10.9 split see [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md).

> ⚠️ Priority: this page is largely **Secondary** (community experience from the Unofficial Visual Pinball Wiki); where it disagrees with the Primary VPX docs, the Primary claim is kept on the owning page.

## Why the Leap Is Low-Risk

Per the community guide ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)):

- **10.8 and 10.9 coexist** — 10.9 settings live in their own per-minor-version folder, so the 10.8 install stays untouched as a fallback (corroborated by the Primary `VPinballX.ini` subfolder-per-minor-version rule, [raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md))
- **Table/folder layouts do not have to be redone** — the legacy layout is still honored in all but a few edge cases (see §Keeping the Legacy Layout)
- The subcomponents 10.8 required (VPinMAME, B2S Server, Freezy DMD Extensions, DOF, PinUP Player) are drawn into VPX as plugins, so graphics/latency gains come without maintaining a half-dozen external clients — upstream corrected the list's "Pinup Popper" to **PinUP Player** on 2026-12-06 (commit `ec33643`), consistent with the player being the media-render component rather than the PinUp Popper frontend (see [PinUp Player](../projects/PinUp%20Player.md))

## Choosing a Build

Since upstream 2026-12-12 the guide distinguishes **two Windows build families** (corroborated by the Primary [Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md) §Download artifact names, same day):

- **Mainline (standalone-style) build — the dev-recommended default**: relies completely on the new plugin system and eliminates the old Windows editor. Download name: `VPinballX-10.9.0-<build>-<hash>-windows-x64-Release.zip` (unqualified `VPinballX-...` names; the same unqualified family covers the Windows player and the macOS/Linux/mobile/SBC/web packages)
- **Legacy build** — `VPinballX-Legacy_BGFX-10.9.0-<build>-<hash>-windows-x64-Release.zip`: keeps the classic Windows editor (next to the new live editor) **and** compatibility with COM objects / legacy components. Pick it only if one of the guide's three niche situations applies:
  1. you rely heavily on the traditional Windows editor interface
  2. you really want to keep using **PAC** files and already have an existing setup capable of using them
  3. you want to keep using **Pinemhi** at all (until it is updated for compatibility)

  If none apply — "or you do not know what I'm talking about" — take the mainline build. The Primary docs describe the Legacy packages as Windows-only, carrying the `Legacy` marker plus the renderer name (`VPinballX-Legacy_BGFX-...`, `VPinballX-Legacy_GL-...`, `VPinballX-Legacy_DX9-...`), and as using the deprecated Microsoft VBScript interpreter instead of the new one ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install), [raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md))

## Installing 10.9

10.9 remains a development stream, but as of upstream 2026-12-12 **official beta releases exist**: for the latest official beta, grab it from the vpinball repository's **Releases** section. For the most up-to-the-minute features, download a GitHub Actions **build** instead: sign in to GitHub (artifact downloads require a login), open **Actions**, pick the newest workflow run with a green check, and download the chosen build's zip (names above). Extract to a **new** folder — never over an existing 10.8 install.

- Do **not** install the "GL" build: it is being deprecated, and OpenGL is selectable as a backend inside the BGFX build ([raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md))
- Use the **64-bit** build: 10.8 already had a 64-bit edition and every subcomponent supports it; the official mainline version is not even offered in x86, and the guide sees no remaining case for x86 apart from a Legacy build running legacy 32-bit-only components (e.g. an old Pinmame), where the 64-bit Pinmame is the better fix

## Editor vs Table UI

Culture shock for 10.8 veterans ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)):

- Launching the exe opens the **mini frontend**, not the classic editor; the editor needs the `-edit` command-line argument (see [Visual Pinball X](../projects/Visual%20Pinball%20X.md))
- `F12` opens the revised in-game UI holding **all** system and table settings (tabs on top, categories at the left, options at the right); the same UI is available in the frontend, so global setup is done there without loading a table
- The community description of navigation by the flipper/magnasave buttons matches the Primary in-game UI input model — see [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md), §In-Game UI

## Settings Migration

Existing control mappings and settings (e.g. the window-mode playfield size/angle measurements) are **copied automatically** into the starting 10.9 ini on first launch, whenever no 10.9 ini exists — key mappings already correct in 10.8 generally need no rework ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)).

## Startup Wizard

The first 10.9 launch opens the **Startup Wizard** (the Primary changelog lists it as display mode, physical displays, output layout, cabinet dimensions and table folders — [raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)):

| Screen | Content |
|---|---|
| 2 | Desktop / Full Single Screen / Cabinet / VR mode |
| 3 | Name, enable/disable each connected display |
| 4–7 | Assign **Playfield**, **Backglass**, **Score view** (formerly FullDMD) and **Topper**; per display choose borderless fullscreen or windowed, separate display, embedded in the playfield (FSS/desktop), or disabled |
| 8 | Cabinet dimensions (usually propagated from 10.8) — improves out-of-the-box accuracy of the **Window point of view** projection in cabinet mode, see [VPX View Setup](VPX%20View%20Setup.md) |
| 9 | Table folder location |

A restart is prompted, then VPX asks per detected input controller (e.g. Pinscape) whether to apply **default control mappings**. Answer *no* if mappings were altered on the controller side in 10.8, to preserve them ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)).

## Graphics Backends and Sync

In the `F12` UI: **Settings → Graphics** — cabinet fit mode (Fit to Table / Fit to Screen / Manual) and the **graphics backend**. The BGFX build offers **Direct3D 11, Direct3D 12, Vulkan, OpenGL** on Windows; Vulkan or D3D12 usually perform best, DX11 is the dev-recommended default. Check with the `F11` FPS monitor ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)).

- **Frame Pacing** is the recommended synchronization setting for every BGFX backend, with **1 pre-rendered frame** to minimize input latency — Primary corroboration in [VPX Latency](VPX%20Latency.md) ([raw/VPX/repo/docs/Latency.md](https://github.com/vpinball/vpinball/blob/master/docs/Latency.md))

## Audio

**Sound** in the `F12` UI keeps separate backglass and playfield output devices. For the traditional six-speaker cabinet setup the guide assigns Backglass = 2 front channels and Playfield = 6ch side & rear at the lockbar, with or without New Mixing ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)).

## Coin Door Switches

Coin-door switch behavior settings are **not** in the global ini or the UI as of the guide (2026-12-05): they remain in `VPMKeys.vbs` in the install's `scripts` folder, with the same values as in 10.8. The Primary scripts changelog documents the corresponding knobs (`toggleKeyCoinDoor`, `inverseKeyCoinDoor` in `VPMKeys.vbs`) ([raw/VPX/repo/docs/Changelog_Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog_Scripts.txt), [raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)).

## Plugins — Enabling and Legacy Paths

Enable the relevant plugins in the Plugins settings page — typically Pinmame, B2S, PUP, Serum, VNI, Altsound, plus DOF and DMDUtil for cabinet/real-DMD users; enabling them is usually sufficient ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt) for the plugin list, [raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install) for the practical list).

- **Keeping legacy paths**: when the old folder layout is kept, each plugin must be told where its files live — the Pinmame plugin's Pinmame install location, the PUP `pupvideos` folder, the Serum and VNI altcolor folders (configured separately), etc. All plugin global settings are stored in the same `VPinballX.ini`.
- 10.9 **mixes layouts**: content is searched in the new per-table folders first, then in the configured legacy folders — a partial, table-by-table migration works (corroborated by the Primary three-step search priority, [raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md)).

## Nudge and Plunger

The `F12` Nudge & Tilt and Plunger pages now plot **live sensor graphs**; full setup details are on [VPX Accelerometer Input](VPX%20Accelerometer%20Input.md) and [VPX Plunger Input](VPX%20Plunger%20Input.md). From the migration guide ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)):

- **Emulated tilt plumb** should be turned **off** when a real tilt bob is wired up
- **Cabinet Weight** (kg) is the most meaningful nudge value for cabinet users — too low gives weak nudges, too high gives wild ones
- The accelerometer **Sensor Unit** must match the range set in the output controller's firmware (Classic Pinscape defaults to 1 gravity, Pico and others to 2 gravity — "Dynamic Range" in the Pinscape Config Tool); see [Pinscape Pico](Pinscape%20Pico.md)
- **Velocity** axes may only be mapped when the controller actually reports them (as of the guide: Pinscape, Pinscape Pico, and some Dude's Cab beta firmwares) — mapping a non-existent velocity axis is called out as a mistake to avoid
- Plunger velocity sensing is more predictable for skill shots but needs dialing in: the guide reports the `Pinscape Plunger Velocity` unit yielding far too little force (vpinball issue #4055) and runs a **custom unit scale ≈ 19** (KL25Z + Arnoz PotAr), unmapping velocity as the fallback to position-only sensing

## Display Plugins: Nixie, B2S/DMD, PUP

- **FullDMD users: set the Scoreview renderer priorities — do NOT disable Nixie** — the guide's Nixie advice was re-revised upstream 2026-12-12, retracting the earlier "disable Nixie" recommendation: Nixie has meanwhile become an **ancillary requirement for some Spike 2 emulation options**, so the priority problem should be solved "the right way" from the start. In **Display Settings → Scoreview Display**, near the bottom, set the **Renderer Priorities** numbers (highest wins) so **PUP is highest (say 5), B2S next (3), Nixie lowest (1)** — otherwise the FullDMD screen will not show up on any table that activates Nixie (observation from the community guide, not a changelog fact). **SlimDMD** users will most likely want **Nixie at the highest priority** instead. Earlier guidance (2026-12-09) had scoped a blanket disable to 3-screen FullDMD cabinets — superseded — see [VPX Nixie Plugin](VPX%20Nixie%20Plugin.md)
- **B2S plugin**: replaces the external B2S Server (no separate taskbar window, no `screenres` editor; smoother animations, richer alphanumeric rendering). DMD/FlexDMD content is rendered **by the B2S plugin**, so it is no longer a manually positioned window — but the DMD must be added per table: B2S plugin settings → **Edit B2S** → **Add DMD** (choose Backglass or Scoreview) → **Automatically Position**, then fine-tune position/size with live preview, and save. Automatic positioning looks for **pure black** pixels, so artistic frames around the DMD area need manual placement. **This has to be repeated for every table** ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install); default-on B2S plugin per [raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **PUP plugin**: reports the Backglass/Scoreview/Topper screens itself and generally "just works"; the per-table `pupvideos` batch file still has to be run once to declare the screen configuration. For a table whose DMD screen must render **over** the PUP video, use the PUP plugin's **Edit Screens.Res** — same steps as for B2S DMDs above. See [PuP Packs](PuP%20Packs.md)

## DOF

The DOF plugin works once enabled, but the online **DOF Config Tool** is still required and its files still need periodic updates. The expected config location moves to `%APPDATA%\Vpinball\10.9\directoutput` (new config zips unzip directly there), and the plugin can instead be pointed at an existing `DirectOutput` folder ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install); config folder per [VPX File Layout](VPX%20File%20Layout.md)).

- ⚠️ CONFLICT (secondary source): "the DOF Plugin requires the B2S Plugin to be enabled; with B2S off, only the legacy B2S installation calls the legacy DOF framework"
  ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)) — Primary: the VPX plugin list documents DOF as an independent built-in plugin ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)); the community DOF guide describes the built-in 10.8.1-era plugin path as needing no B2S installation ([raw/ExternalWikis/dekay-vpinball-wiki/repo/DOF-‐The-Direct-Output-Framework.md](https://github.com/dekay/vpinball-wiki/wiki/DOF-%E2%80%90-The-Direct-Output-Framework)). Read the guide's statement as guidance for cabinets that keep **legacy B2S** for some tables (PAC files, Pinemhi) — for those, keeping the legacy `DirectOutput` config folder means updating only one set of configuration files. See [DirectOutput Framework](../projects/DirectOutput%20Framework.md)

## Altcolors, Altsounds, and PAC

- **Altsound**: enable the plugin. **Altcolor** is split across two plugins — **Serum** (`.cromc`) and **VNI** (`.pal`/`.vni`); with the plugin enabled and a supported colorization present, ROM colorization loads with no Pinmame settings changes. See [Altcolor](Altcolor.md)
- Serum prefers **64p "high-def"** DMD rendering; disable the 64p resolution in the Serum plugin settings to force the classic 32p look ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install), [raw/ExternalWikis/dekay-vpinball-wiki/repo/Altcolor.md](https://github.com/dekay/vpinball-wiki/wiki/Altcolor))
- **`.pac` files are supported by no plugin.** For tables that need them, disable the B2S plugin as a **table override**; 10.9 then calls the legacy components and the other screens behave as in 10.8

## Table Aliases (`alias.txt`)

10.9 does **not** read the global `VPinMAME\VPMAlias.txt`, even when the Pinmame plugin is pointed at the legacy folder. It looks for `alias.txt` in the table's `pinmame` folder, preferring one file per table holding only that table's line; the line format is unchanged from `VPMAlias.txt`. Keeping the legacy layout works as a stopgap: copy `VPMAlias.txt` to `alias.txt` in the legacy VPinmame root (extra content in the file is tolerated) and point the Pinmame plugin at it ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install); per-table `pinmame/alias.txt` per [raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md), [VPX File Layout](VPX%20File%20Layout.md))

## Pinemhi

Pinemhi does not work with the 10.9 plugins as of the guide: it cannot use the nested per-table layout, and the plugins do not broadcast the ROM name the way the legacy components did, so its monitor cannot tell which game is playing. To keep using it: stay on the legacy layout for those tables (enough for **romless** tables patched with the Pinemhi snippet, which do not use Pinmame) and disable the Pinmame/B2S plugins — so the legacy Pinmame and B2S installs must be maintained ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install))

## Keeping the Legacy Layout — Edge Cases

If the table folders are not reorganized ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)):

- The install folder does **not** have to move (Program Files is only a suggestion)
- The whole `Visual Pinball\user` folder must be **copied next to the tables**: 10.9 honors most legacy file locations but does not read the old `user` folder location. The Primary layout doc places script-saved values in the per-table `user/` folder (`VPReg.ini`), consistent with per-table co-location ([raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md))
- Settings no longer live next to the install: `VPinballX.ini` is in the Roaming-profile `VPinballX\10.9` folder and the UI covers essentially all of it; the move away from Registry storage is called out as a maintainability win — see [VPX File Layout](VPX%20File%20Layout.md)
- The **built-in frontend** is the hard limitation: it requires a `medias` folder relative to each table, with the new naming, and cannot be mapped elsewhere — see [VPX Frontend](VPX%20Frontend.md)

## Migrating the Files (Tools)

When ready to move to the per-table layout, community migration tools copy each table and its companions into a compliant per-table folder, after which the loose table/B2S/ini/res files can be deleted ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)):

- **Major Frenchy's VPX Merging Tool** — the first tool released; drag-and-drop, can strip `.vbs` files from `.vpx`, optimizes for Popper users (copies/renames Popper media) — [Major Frenchy's VPX Merging Tool](https://github.com/MajorFrenchy/VPX-Standalone-Merging-Tool)
- **PinballX Database Manager** — cabinet manager for PinballX/PinballY with a copy-to-new-structure feature — [PinballX Database Manager](https://forums.gameex.com/forums/files/file/2499-pinballx-database-manager/)

The devs prescribe a `Visual Pinball Tables` folder in Documents; the guide sees no real drawback in a `Tables` folder inside the install folder ([raw/VPX/repo/docs/FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md))

## Frontend

The exe launches the built-in **mini frontend** by default; third-party frontends (PinUp, VPinFE) keep working unchanged. Tables in the legacy layout are listed by the built-in frontend, but no playfield/wheel art appears until a table adopts the new media layout; the frontend can capture its own media ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install), [VPX Frontend](VPX%20Frontend.md))

## See Also
- [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md) — the 10.8/10.9 feature split
- [VPX File Layout](VPX%20File%20Layout.md) · [VPX Frontend](VPX%20Frontend.md) · [VPX Standalone](VPX%20Standalone.md)
- [VPX Accelerometer Input](VPX%20Accelerometer%20Input.md) · [VPX Plunger Input](VPX%20Plunger%20Input.md) · [VPX View Setup](VPX%20View%20Setup.md)
- [B2S Plugins](B2S%20Plugins.md) · [DMD](DMD.md) · [PuP Packs](PuP%20Packs.md) · [VPX Nixie Plugin](VPX%20Nixie%20Plugin.md) · [Altcolor](Altcolor.md)
- [DirectOutput Framework](../projects/DirectOutput%20Framework.md) · [Unofficial Visual Pinball Wiki](../sources/Unofficial%20Visual%20Pinball%20Wiki.md) — source collection (secondary)
