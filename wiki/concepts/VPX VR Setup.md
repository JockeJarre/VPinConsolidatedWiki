# VPX VR Setup

Operational setup for running [Visual Pinball X](../projects/Visual%20Pinball%20X.md) tables in VR: the OpenXR space-reference and positioning model with its `PlayerVR.*` settings, augmented-reality passthrough, enabling per-table VR rooms, the OpenComposite performance mod, disabling Asynchronous Spacewarp, and ROM chores that bite in VR cabinets. For the rendering/stereo theory see [VPX Stereo 3D](VPX%20Stereo%203D.md).

> Sources: Primary — the official VR doc ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md), added upstream 2026-11-06, scoped to VPX 10.9.0 Beta — space-reference model revised upstream 2026-11-20); secondary — community wiki, largely from a Reddit write-up by SuperFromND (site: superfromnd.gitlab.io/vpx/). Discord has VR General/Software/Hardware/Tables channels.

## Platform Support

- ⚠️ CONFLICT (secondary source): "At time of writing, only the Windows version of VPinball supports VR… work is currently underway to port VPinball to the cross-platform OpenXR API"
  ([raw/ExternalWikis/dekay-vpinball-wiki/repo/VR.md](https://github.com/dekay/vpinball-wiki/wiki/VR), opening NOTE) — Primary: [VPX Stereo 3D](VPX%20Stereo%203D.md) lists **VR headsets via OpenXR (BGFX build)** as shipping, and the same community collection's About-Visual-Pinball.md describes BGFX with OpenXR VR cross-platform. Dated snapshot (2025) — keep the primary claim

## Space References (Primary)

VPX renders the virtual world in **2 nested space references** used by table parts and groups (`PartGroupData::SpaceReference`) ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md), model revised upstream 2026-11-20 — the 10.8.1-beta model had 4 spaces, Room / Cabinet feet / Cabinet / Playfield, collapsed so the cabinet rides with the playfield):

- **Room** — the real-world room, unscaled, matching your physical space; VR room environment models must be modeled at real-world scale
- **Playfield** — the simulation space: the whole anchored assembly (**cabinet included**), uniformly scaled so its lockbar matches the target lockbar width, positioned so the lockbar lands at the target lockbar height, and inclined by the playfield slope; **the only space that supports physics** (balls, flippers, … are simulated in table coordinates)

Table files store cabinet-size information (glass height, playfield position inside the cabinet) which must match the cabinet model in the VR scene ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt)).

Parts are assigned to a space in their **part group properties** ('Inherit', 'Playfield', 'Room'; Inherit uses the parent group's space, the root defaulting to Playfield) ([raw/VPX/repo/docs/Upgrading Table 10.9.0.md](https://github.com/vpinball/vpinball/blob/master/docs/Upgrading%20Table%2010.9.0.md)). In VPZ packs the space reference is stored as `reference_space` (0 inherit, 1 playfield, 2 room); the older `space_reference` numbering is read only for compatibility ([raw/VPX/repo/docs/VPZ File Format.md](https://github.com/vpinball/vpinball/blob/master/docs/VPZ%20File%20Format.md)).

## Rendering in VR

- Supersampling (**FSAA**, now bicubic downsampling) is used in VR as well, **replacing the former VR resolution factor** ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt), upstream 2026-11-29)

## User Interface in VR

The in-game UI (`F12`) in VR is a **panel fixed in space**, operated by pointing a controller at it and clicking ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md), added upstream 2026-11-29):

- While at least one controller points at an **interactive** UI panel, the controllers are reserved for pointing, clicking, and dragging on that UI — their Input Manager mappings are **suspended**, and resume when no controller points at the panel
- Non-interactive overlays (performance, notifications, plumb) are rendered on the table glass
- **View-positioning actions retarget to the panel while it is shown** (upstream 2026-12-01): **Align VR view** places the panel upright in front of your head and restores its default size; **view move keys** nudge it along its own plane, vertically, and front/back along its normal; **Align VR view using controllers** positions the panel continuously from both controller grip positions — controller spacing defines the panel width, height keeps a 16:9 ratio, the bottom edge floats 5 cm above the average controller height and 30 cm away along the controller-span direction; disabling the mode freezes the last position/size. Panel placement is **not saved** — hiding the UI or recentering restores the default placement ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md))
- The XR frontend is submitted as a head-locked quad layer so the whole frontend UI is usable in a headset — see [VPX Frontend](VPX%20Frontend.md)

## Positioning Parameters (Primary)

Transforms are computed from the *headset room positioning* plus the *target lockbar dimensions*; distances in cm, angles in degrees ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md)):

- **Room positioning** (global, auto-saved session calibration): `PlayerVR.RoomYaw`, `PlayerVR.RoomOffsetX/Y/Z` — shift the whole anchored assembly to correct tracking drift, wrong floor height, or chosen standing spot; written back to app settings when a game exits
- **Lockbar dimensions** (global): `PlayerVR.OverrideLockbarWidth` / `PlayerVR.OverrideLockbarHeight` scale/position the cabinet to the custom `Player.LockbarWidth` / `Player.LockbarHeight` measured on your real cabinet; when disabled the table-authored values are used. These also drive the non-VR cabinet layout preview
- **Per-table offsets**: `PlayerVR.TableOffsetY` (playfield-end → lockbar distance), `PlayerVR.TableOffsetZ` (glass height correction) — saved per table, never globally
- **Adjusting while playing** (when no interactive UI panel is shown — while one is shown these controls adjust the panel instead, see §User Interface in VR): view move keys (numpad 8/2 up/down plus bindable front/back/left/right) nudge the room offset; **Align VR view** (numpad 5) recenters the room on the current head pose to the standing position defined by `Player.ScreenPlayerX/Y`; **controller recentering** — hold both controllers on the physical lockbar and enable the action, with `PlayerVR.ControllerCabYOffset` / `PlayerVR.ControllerCabZOffset` correcting controller-stand placement
- **Seated play**: `PlayerVR.SeatedTilt` tilts the whole cabinet toward the player (view only, physics unchanged). The 10.8.1-beta `PlayerVR.LockFeetToGround` setting was **removed upstream 2026-11-20**, replaced by an option to unlock the feet from the real ground (e.g. to play a mini pin placed on a desk); a custom lockbar width can be measured with the controllers during view centering ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md))
- **Desktop window & VR** (upstream 2026-11-20): while playing in VR the desktop window can show black, the full scene, the playfield only, or one eye mirrored; VR positioning is saved in the app settings; OpenXR backends are supported **on Linux** as well ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- **Enabling VR**: set the **VR** combo of the editor toolbar to *Enabled* (`PlayerVR.AskToTurnOn = 0`, default *Disabled*). For the WiVRn (Linux) and OXRSys (macOS → iPhone/Quest) streaming setups the docs tell you to set `AskToTurnOn = 0` in the `[PlayerVR]` section of `VPinballX.ini` directly, since those paths are typically driven outside the Windows editor. VR support via OpenVR in the OpenGL build is **removed in 10.9.0** — VR is OpenXR in the BGFX flavor ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md), [raw/VPX/repo/docs/Build Differences.md](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md), upstream 2026-11-27/29)
- **In-play view keys**: 'Align VR view' is documented as the keypad-5 in-play action, remappable in the in-game menu ([raw/VPX/repo/docs/Hotkeys.txt](https://github.com/vpinball/vpinball/blob/master/docs/Hotkeys.txt)); in VR the stereo-selection action (`F10` by default) cycles the desktop display mode instead of stereo rendering ([raw/VPX/repo/docs/Stereo.md](https://github.com/vpinball/vpinball/blob/master/docs/Stereo.md))

## Augmented Reality (Primary)

With PCVR, VPX supports augmented reality (passthrough) via **colorkeyed rendering**: use a VR streamer that supports colorkeyed passthrough (e.g. **Virtual Desktop**), set the keyed color to full black (all channels 0) with the lowest possible tolerance, enable **'Color Keyed Passthrough'** (`PlayerVR.UsePassthroughColor`) in the in-game UI's **VR Settings** page, and play tables that do not cover the whole environment with a virtual room ([raw/VPX/repo/docs/VR.md](https://github.com/vpinball/vpinball/blob/master/docs/VR.md))

On headsets with **native passthrough** (Meta Quest, `XR_FB_passthrough`), the same setting uses the headset's native passthrough — no streamer color key is needed (upstream 2026-11-29)

## Enabling VR Mode per Table

Newer tables (especially **VPinWorkshop**) auto-detect VR. For others ([raw/ExternalWikis/dekay-vpinball-wiki/repo/VR.md](https://github.com/dekay/vpinball-wiki/wiki/VR), §Manually enabling VR mode):

1. Open the `.vpx` in the VPX Editor → **View → Script**
2. Ctrl-F for **`VRRoom`** (VPinWorkshop standard) or `VR` / `VROn`
3. Set the value: **0 = VR off, 1 = VR on**; other numbers select multiple VR rooms

Tables with no VR support still run as "a floating playfield in a black void without a backglass or DMD."

## Oculus / Quest Performance: OpenComposite

Stock Quest Link requires **both** Quest Link and SteamVR running — a performance hit. The fix (GitLab **znixian/OpenOVR**):

1. Per-Game Installation → download the 64-bit DLL (usually the right one)
2. Rename `openvr_api64.dll` in the VPX folder (e.g. `openvr_api64_steamvr.dll`)
3. Drop in the downloaded DLL
4. In **Preferences → VR Settings**, VR Mode must **NOT be "VR autodetect"** — with OpenComposite installed, autodetect crashes VPX on table start

## Asynchronous Spacewarp ("Why did my FPS cut in half!?")

ASW (Oculus) / Motion Smoothing (SteamVR) renders half the frames and fakes the rest — very visible in pinball because the eyes track the fast silver ball ([raw/ExternalWikis/dekay-vpinball-wiki/repo/VR.md](https://github.com/dekay/vpinball-wiki/wiki/VR)

- **Oculus**: open Oculus Debug Tool (`C:\Program Files\Oculus\Support\oculus-diagnostics\`) → Service → **(PC) Asynchronous Spacewarp → Disabled**
- **SteamVR**: Video Settings → uncheck **Motion Smoothing**
- Recommended to disable both unless deliberately using the frame-rate features

## VR Cabinet ROM Chores

- **PinMAME splash screen**: every ROM start shows a click-to-close splash. Disable via VPinMAME **Setup.exe / Setup64.exe → Setup Defaults… → enable Cabinet Mode → OK → exit**
- **Bally (mpu38) / Gottlieb-Premier (mpu37) NVRAM**: many later ROMs "will not accept coins or even really function without initialized NVRAM". Service-menu init is slow; a pre-initialized pack exists (VPForums download #1362, `bally_6803_gts3_nvram.zip`) — drop the `.nv` files into VPinMAME's **nvram** folder

## See Also

- [VPX Stereo 3D](VPX%20Stereo%203D.md) — stereo rendering and output modes
- [VPX View Setup](VPX%20View%20Setup.md) — non-VR camera setup
- [VPX Latency](VPX%20Latency.md) — frame pacing concerns shared with VR
- [VPX Frontend](VPX%20Frontend.md) — the XR frontend presentation (head-locked quad layer)
- [Pinscape Pico](Pinscape%20Pico.md) — Android-Quest builds see VR tables via Force VR Rendering Mode ([VPX Standalone](VPX%20Standalone.md))
- [Unofficial Visual Pinball Wiki](../sources/Unofficial%20Visual%20Pinball%20Wiki.md) — source collection (secondary)
- [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md) — consolidated 10.8/10.9 split
- [VPX Quest Setup](VPX%20Quest%20Setup.md) — Native Meta Quest (Quest 3): sideload, table transfer, controller/haptics, passthrough
