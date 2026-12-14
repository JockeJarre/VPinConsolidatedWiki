# Altcolor

Altcolor is the alternate/multicolor DMD display for a table whose original machine had a monochrome, fixed-color display. Five colorization formats exist, in order from oldest to most modern; only the open formats are supported by VPinball's built-in plugin system.

> Source: community wiki (secondary). See [DMD](DMD.md) for the display itself, [VPX File Layout](VPX%20File%20Layout.md) for folder placement.

## Format Ladder

([raw/ExternalWikis/dekay-vpinball-wiki/repo/Altcolor.md](https://github.com/dekay/vpinball-wiki/wiki/Altcolor), §Introduction)

| # | Format | What it is | Built-in support |
|---|--------|-----------|------------------|
| 1 | **PAL** | 4-color palette applied to the ROM's DMD output | Yes |
| 2 | **Patched ROM + PAL** | ROM patched for color (SAM), needs its matching PAL | Yes |
| 3 | **PAL & VNI pair** | Two files providing the colorization | Yes (unencrypted only) |
| 4 | **PAC** | Encrypted PAL+VNI, closed source | **No** — decrypt, or Windows-only third-party plugin |
| 5 | **Serum** | `.cROMc`; open source; actively produced | Yes |

## PAL

- A PAL is a **four-color palette** that recolors the ROM's DMD output
- **Manufacturer-dependent**: a Stern PAL on a Bally ROM yields wrong colors ([raw/ExternalWikis/dekay-vpinball-wiki/repo/PAL-‐-4-Colors.md](https://github.com/dekay/vpinball-wiki/wiki/PAL-%E2%80%90-4-Colors)
- Patched ROMs are identified by a **trailing `c`** in the filename: `st_161hc.zip` is the patched form of `st_161h.zip`; SAM color patches use trailing `c` **or** `hc` ([raw/ExternalWikis/dekay-vpinball-wiki/repo/PAL-with-patched-ROM.md](https://github.com/dekay/vpinball-wiki/wiki/PAL-with-patched-ROM), PAL-with-patched-ROMs-(SAM-Color).md)
- **Without its matching PAL, a patched ROM behaves exactly like the unpatched ROM**
- DIY SAM path: original ROM + diff file + PAL; pre-patched ROM + PAL also works. Placement: ROM in `pinmame/roms/`, PAL as `pinmame/altcolor/<romname>/pin2dmd.pal`
- Known patch authors recorded on the source wiki: pinballmike (AC/DC, Metallica), sharkky (Avengers, Big Buck Hunter, Mustang, Spiderman VE, Star Trek), Toon (Shrek)

## VNI

- Pair of files (`<rom>.pal` + `<rom>.vni`) named after the ROM, in `vni/<rom>/` next to the `.vpx` file; the legacy names `pin2dmd.vni` / `pin2dmd.pal` and the `pinmame/altcolor/<romname>/` folder are also accepted ([raw/ExternalWikis/dekay-vpinball-wiki/repo/VNI-Plugin.md](https://github.com/dekay/vpinball-wiki/wiki/VNI-Plugin)
- **"Only unencrypted colorization files are supported by VPinball's built-in plugin system"**

## PAC

- PAC is an encrypted, closed-source release: shipped with a hardware DMD holding the decryption key, under a license whose fee went to children's charities; once decrypted a PAC is simply a PAL + VNI set ([raw/ExternalWikis/dekay-vpinball-wiki/repo/PAC-‐-not-‐(official)-supported.md](https://github.com/dekay/vpinball-wiki/wiki/PAC-%E2%80%90-not-%28official%29-supported)
- The VPinball developers declined to support it; paths are decrypt-to-PAL+VNI, or a **Windows-only** community PAC plugin. The 10.9 transition guide confirms **no VPX plugin supports `.pac`** and prescribes a per-table escape hatch for cabinets that already decrypt them: disable the **B2S plugin as a table override**, so 10.9 calls the legacy components and the other screens behave as in 10.8 ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install), 2026-12-05) — see [VPX 10.8 to 10.9 Migration](VPX%2010.8%20to%2010.9%20Migration.md)
- ⚠️ CONFLICT (secondary source): PAC not supported by VPinball's built-in plugin system
  ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Altcolor.md](https://github.com/dekay/vpinball-wiki/wiki/Altcolor), §Introduction/§VNI Plugin) — Primary: [DMD Extensions](../projects/DMD%20Extensions.md) lists VNI/PAL/PAC as supported by *freezy's colorizer* — scopes differ: the DMD Extensions device colorizer accepts PAC; VPX's built-in plugin system does not

## Serum

- Open format, natively supported; "the most modern version of Altcolor for which new colorizations are being actively created" ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Altcolor.md](https://github.com/dekay/vpinball-wiki/wiki/Altcolor)
- Placement: `serum/<rom>/<rom>.cromc` next to the `.vpx` file ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Serum-Plugin.md](https://github.com/dekay/vpinball-wiki/wiki/Serum-Plugin), e.g. `serum/twenty4_150/twenty4_150.cROMc`)
- **`.crz` → `.cROMc` migration, completed upstream (2026-12-13)**: `.crz` is the original, memory- and disk-hungry format; the newer `.cROMc` is much more efficient, and **support for the older `.crz` format was dropped in VPinball 10.9+ in December 2026** (the community wiki cites upstream commit [`ff6a338`](https://github.com/vpinball/vpinball/commit/ff6a338bb08bd5b2f34804c7689eddc32c2a6902)) — its earlier claim that VPinball **auto-generated a `.cromc` for any older `.crz` it found at runtime** has been retracted from the page ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Altcolor.md](https://github.com/dekay/vpinball-wiki/wiki/Altcolor), §Serum Plugin)
- **`.cROMc` is now the primary-documented format (upstream 2026-12-12/13)**: the Primary VPX [FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md) layout tree shows `serum/<rom>/xxx.cROMc` (the `.crz` entry is gone from the tree), and the [DMD Extensions](../projects/DMD%20Extensions.md) README documents the bundled **libserum 3.0.0 loading only `.cROMc`** — `.cRZ`, `.cROM` and Serum v1 files are not loaded, renaming an older file does not convert it, and a compatible `.cROMc` must be obtained from the colorization's author ([raw/DMD-Extensions/repo/README.md](https://github.com/freezy/dmd-extensions/blob/master/README.md))
- ✅ CONFLICT resolved (was: secondary called `.crz` legacy and `.cromc` its successor while the Primary docs only listed `.cRZ`): the Primary sources now document `.cROMc` — [FileLayout.md](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md) and the DMD Extensions README (libserum 3.0.0) — so the secondary claim ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Altcolor.md](https://github.com/dekay/vpinball-wiki/wiki/Altcolor), §Serum Plugin) now agrees with Primary; the secondary wiki's earlier **auto-generation of `.cromc` from `.crz` at runtime** claim was retracted upstream on 2026-12-13 — the page now states `.crz` support was dropped in 10.9+, in line with libserum 3.0.0 refusing to load or convert old files
- **Serum "HD" colorizations blur the DMD dots**: some Serum colorizations carry a built-in HD rendering that is denser than the real 128×32 panel, so the individual dots are barely distinct and artifacting appears (while the plain DMD looks fine). Fix from the **Serum Plugin settings** in the `F12` in-game UI: set **'Disabled Sized'** from *None* to **32px height** (64px height as the alternative), save globally or per table, then toggle the plugin's **Enable** Off and On for the change to take effect ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Altcolor.md](https://github.com/dekay/vpinball-wiki/wiki/Altcolor), §Serum Plugin, upstream 2026-11-25; setting name as written upstream)
- Colorizations distributed on VPUniverse file category 173, "Serum DMD Colorizations"
- On [VPX Standalone](VPX%20Standalone.md) mobile, Serum (`.cRZ` at `pinmame/altcolor/<name>/<name>.cRZ`, enabled via `UseVPMColoredDMD = True` before `LoadVPM`) is the **only** working DMD color format — all others are closed/unsupported there ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Optimizations-For-iOS-Etc.md](https://github.com/dekay/vpinball-wiki/wiki/Optimizations-For-iOS-Etc), §Intermission)

## Choosing a Format

The community wiki's guidance: "an Altcolor available in the newer Serum format might be a better choice than PAL & VNI" ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Altcolor.md](https://github.com/dekay/vpinball-wiki/wiki/Altcolor) Its ~50-game tested PAL & VNI list (Addams Family, Cactus Canyon, Medieval Madness, Monster Bash, Terminator 2, X-Men LE, …) was tested on VPinball Standalone 10.8.1 mobile, "at least partially working."

## See Also

- [DMD](DMD.md) — the dot-matrix display being colorized
- [DMD Extensions](../projects/DMD%20Extensions.md) — hardware/display colorizer with its own format support
- [VPX File Layout](VPX%20File%20Layout.md) — serum/, vni/, pinmame/altcolor/ placement
- [FlexDMD](../projects/FlexDMD.md) — scriptable DMD rendering, an alternative to ROM colorization
- [Unofficial Visual Pinball Wiki](../sources/Unofficial%20Visual%20Pinball%20Wiki.md) — source collection (secondary)
