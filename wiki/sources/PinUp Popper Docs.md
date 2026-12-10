# PinUp Popper Docs

PinUp Popper (PUP) is a frontend and media server for virtual pinball cabinets, supporting full-screen video, DMD media, and controller integration.

## Canonical Upstream

- [PinUp Popper Wiki](https://www.nailbuster.com/wikipinup/doku.php?id=start)

## Source Files

Run `update-raw.ps1` to mirror the public PinUp Popper wiki into local HTML snapshots under [raw/PUP/site](https://www.nailbuster.com/wikipinup/doku.php?id=start).

The checked-in repository still only includes [raw/PUP/Documentation.url](https://www.nailbuster.com/wikipinup/doku.php?id=start); mirrored HTML pages are generated locally and are not committed.

Current snapshot file count: 80 mirrored HTML pages plus [site-index.json](https://www.nailbuster.com/wikipinup/doku.php?id=start) (full re-crawl 2026-11-04; content stable, page count 78 → 80). Observation from the 2026-12-10 refresh: the crawl mirrors **79 top-level pages**; the 80th `site-index.json` entry (`https:www.nailbuster.com:wikipinup:doku.php`) is a self-referential crawler artifact saved at a nested path, not a real wiki page — do not read its presence/absence as an upstream page change.

## Key Facts

- PinUp Popper is the primary frontend alternative to PinballX
- Handles table launch, media playback (backglass, DMD, wheel, topper), and B2S plugin integration
- Supports PuPPack media overlays and full scripting

## See Also

- [Pincab Setup](../concepts/Pincab%20Setup.md)
- [Screen Configuration](../concepts/Screen%20Configuration.md)
- [Overview](../overview.md)


