# VPX Scripting

[Visual Pinball X](../projects/Visual%20Pinball%20X.md) uses VBScript for table game logic. Scripts handle input, physics interactions, display updates, sound, and communication with PinMAME and [B2S Backglass Server](../projects/B2S%20Backglass%20Server.md).

## Global Variables

### Time
| Variable | Description |
|----------|-------------|
| `GameTime` | Milliseconds since table start |
| `PreciseGameTime` | Seconds since table start (high precision) |
| `SystemTime` | Current system time |
| `FrameIndex` | Current rendered frame number |

### Input Keys
`LeftFlipperKey`, `RightFlipperKey`, `PlungerKey`, `StartGameKey`, `AddCreditKey`, `AddCreditKey2`, `LeftMagnaSave`, `RightMagnaSave`, `LeftTiltKey`, `RightTiltKey`, `CenterTiltKey`, `MechanicalTilt`, `ExitGame`, `VolumeUp`, `VolumeDown`

### Rendering
| Variable | Description |
|----------|-------------|
| `RenderingMode` | 0=2D, 1=[Stereo](VPX%20Stereo%203D.md), 2=VR |
| `WindowWidth` / `WindowHeight` | Render target size |

## Key Element Types

### Ball
Position (`X`, `Y`, `Z`), velocity (`VelX`, `VelY`, `VelZ`), `Mass`, `Radius`, `Image`, `Color`, `BulbIntensityScale`, `ForceReflection`, `Visible`

### Flipper
Position, geometry (`BaseRadius`, `EndRadius`, `Length`, `Height`), angles (`StartAngle`, `EndAngle`), physics (`Force`, `Elasticity`, `Strength`, `Scatter`), `CurrentAngle` (read-only).

Methods: `RotateToEnd()`, `RotateToStart()`

### Light
`State` (0=off, 1=on, 2=blinking), `Color`, `Intensity`, `IntensityScale`, `Fader` (None/Linear/Incandescent), `BlinkPattern`, `Shadows` (0=off, 1=raytraced), `FilamentTemperature`. See [VPX Lights and Rendering](VPX%20Lights%20and%20Rendering.md).

### Plunger
`Position()`, `FireSpeed`, `MechPlunger`, `ParkPosition`, `MechStrength`, `Stroke`. Methods: `Pullback()`, `Fire()`, `CreateBall()`. See [VPX Plunger Input](VPX%20Plunger%20Input.md).

### Bumper
Position, `Force`, `RingDropOffset`, `RingSpeed`, `EnableSkirtAnimation`

### Kicker
Methods: `Kick(angle, speed, inclination)`, `CreateBall()`, `DestroyBall(ballId)`, `LastCapturedBall`

### Wall
`HasHitEvent`, `Elasticity`, `Friction`, `Collideable`, `IsDropped`, `Disabled`

### Ramp
`HeightBottom`/`HeightTop`, `WidthBottom`/`WidthTop`, `Type`, `Elasticity`, `Friction`

### Trigger
Position, `Radius`, `TriggerShape`, `Surface`, `HitHeight`

### Gate
`Damping`, `Elasticity`, `Friction`, `Scatter`, `Visible`, `ShowBracket`, `CurrentAngle` (read-only), `GravityFactor`, `TwoWay`. Under the **10.9 physics profile** `Gate.TwoWay` set at runtime also opens/closes the closed side of a one-way gate (10.8: it only changed the Hit-event side); `Gate.Collidable` and `Gate.Move` apply to it ([raw/VPX/repo/docs/Script API Reference.md](https://github.com/vpinball/vpinball/blob/master/docs/Script%20API%20Reference.md), upstream 2026-12-02) — see [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md)

## Key Events

| Event | Description |
|-------|-------------|
| `Table_Init()` | Table initialization |
| `Table_Exit()` | Table teardown (release COM objects, e.g. PuPlayer) |
| `Table_KeyDown(keycode)` | Key pressed |
| `Table_KeyUp(keycode)` | Key released |
| `Animate()` | Visual property sync (10.8+) |
| `Timer_Timer()` | Timer tick |
| `MusicDone()` | Music finished playing |
| `OnBallBallCollision(ball1, ball2, velocity)` | Ball-to-ball collision |

### Animate Event (10.8+)
Replaces timer-based approaches for syncing visual properties. Called automatically when elements animate:

```vbscript
' OLD (10.7) - timer-based flipper shadow
Sub LeftFlipper_Timer()
  FlipperLSh.RotZ = LeftFlipper.CurrentAngle
End Sub

' NEW (10.8) - Animate event
Sub LeftFlipper_Animate()
  FlipperLSh.RotZ = LeftFlipper.CurrentAngle
End Sub
```

## Audio

| Method | Description |
|--------|-------------|
| `PlaySound(name)` | Play sound effect |
| `StopSound(name)` | Stop sound |
| `PlayMusic(name)` | Play background music |
| `MusicVolume(vol)` | Set music volume |

- Table sounds and music may be `Ogg Opus` files (`.opus`, decoded by libopusfile) — added in the 10.8.1 stream ([raw/VPX/repo/docs/Changelog.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog.txt))
- `PlaySound` parameter semantics spelled out in the API reference (upstream 2026-12-13): **negative `loopcount` loops indefinitely**; `useexisting` **0** starts a new voice (non-infinite sounds may overlap themselves), **1** reuses the first existing voice; when a voice is reused, `restart` **1** restarts it from the beginning and **0** only applies the new settings — infinite loops never overlap ([raw/VPX/repo/docs/Script API Reference.md](https://github.com/vpinball/vpinball/blob/master/docs/Script%20API%20Reference.md))

## DMD Control

| Property | Description |
|----------|-------------|
| `DMDWidth` | DMD pixel width |
| `DMDHeight` | DMD pixel height |
| `DMDPixels` | Byte array (0–100 intensity) for monochrome |
| `DMDColoredPixels` | RGB array for full color |

See [DMD](DMD.md).

## Table Properties

### Physics
`Gravity`, `Friction`, `Elasticity`, `Scatter`, `GlobalDifficulty`, `SlopeMax`/`SlopeMin`, `PhysicsLoopTime`, `NudgeTime`

### Display
`Width`, `Height`, `Inclination`, `Rotation`, `ScaleX`/`ScaleY`/`ScaleZ`, `Layback`, `FieldOfView`

### Lighting
`LightAmbient`, `Light0Emission`, `LightEmissionScale`, `AOScale`, `BloomStrength`

### Stereo
`MaxSeparation`, `ZPD`, `Offset`. See [VPX Stereo 3D](VPX%20Stereo%203D.md).

## Material Control

- `UpdateMaterial(name, ...)` / `GetMaterial(name, ...)` — Dynamic material changes
- `UpdateMaterialPhysics(name, elasticity, friction, scatter)` — Physics material properties
- `MaterialColor(name)` — Base color access

## Serial Communication

For custom hardware integration:
- `GetSerialDevices()` — List COM ports
- `OpenSerial(port)` / `CloseSerial(port)`
- `SetupSerial(baud, bits, parity, stopbit, rts, dtr)`
- `ReadSerial(port)` / `WriteSerial(port, data)`

## PinMAME Helper Classes

Core VBS scripts provide helper classes for common game mechanics:

| Class | Purpose |
|-------|---------|
| `cvpmTrough` | Ball trough management |
| `cvpmSaucer` | Ball saucer/scoop |
| `cvpmMagnet` | Magnetic ball capture |
| `cvpmTurnTable` | Spinning disc mechanics |
| `cvpmMech` | Generic mechanical device |
| `cvpmDropTarget` | Drop target banks |
| `cvpmFlips2` | Flipper management |
| `cvpmNudge` | Nudge handling |

## Utility Methods

| Method | Description |
|--------|-------------|
| `GetCustomParam(1..9)` | Read command-line custom parameters |
| `UserDirectory()` | User data directory path |
| `TablesDirectory()` | Tables folder path |
| `GetBalls()` | Array of all active balls |
| `GetElements()` | Array of all table elements |

## System Script Updates (VPinMAME 3.62, late 2026)

From [raw/VPX/repo/docs/Changelog_Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog_Scripts.txt):

- New system `.vbs` files: `spike1.vbs` (Stern Spike 1), `tecnoplay.vbs` (X Force, Space Team), `wpc_ph.vbs`, `p2k.vbs`, `pinheck.vbs`, `playbar.vbs`
- Hardcoded keys removed from all system scripts: **F12** volume, **F6** dips, **F4** display lock, **F5** double size → all become **in-game UI table options** (VPinMAME COM controller only, not the PinMAME plugin)
- `core.vbs` `cvpmTimer` fixes: `Update` no longer double-copies a queued `GetRef` callback (error 450 halt); `AddTimer2` accepts an object as its ID and fired timers drop the reference; a timer is removed before its callback runs, so an erroring callback no longer blocks queued timers ([raw/VPX/repo/docs/Changelog_Scripts.txt](https://github.com/vpinball/vpinball/blob/master/docs/Changelog_Scripts.txt))
- **`cvpmTimer.PulseSw`**: a pulse stacked on a pulse of the **same switch** closed it again in the pass that opened it, so the emulation saw a single closure (two quick spinner/bumper hits counted as one); it now closes one pass later. `AddTimer2` with a string callback also accepts an object ID (passed through a global) (upstream 2026-12-03)
- **Ball-stack classes**: `cvpmSaucer` no longer spawns a new ball on every later kick-out (e.g. ball search) after a ball entered through an external kicker (`CreateEvents` with a second kicker); `cvpmTrough` and `cvpmSaucer` restore their switches on `vpmTimer.Reset` (emulation restart), like `cvpmBallStack`; `cvpmTrough.IsTrough = False` no longer blocks other troughs from becoming the default trough (the add-ball key failed); `cvpmTrough.CreateEvents` fixed for non-object entries (used an undefined variable; now the exit kicker as `cvpmBallStack`) (upstream 2026-12-03)
- **`cvpmDropTarget.SolUnhit`** (and thus the reset solenoids) fixed for **walls**: only HitTargets were raised, walls stayed dropped (upstream 2026-12-03)
- **`cvpmDips`**: fixed with more than 100 items (subscript out of range); instances created by the `vpmShowDips` handler on every option change no longer pile up — new ones replace the previous ones (upstream 2026-12-03)
- **Flipper setup**: `vpmInit` no longer hides errors of the flipper setup (fast flips were silently disabled); `vpmFlips.RomFlip` fixed for an unset flipper callback (operator precedence) (upstream 2026-12-03)
- **`CheckScript`/`LoadScript` now find scripts next to the table** (searched like `GetTextFile`: table folder, then the VPX script folders; a file found nowhere logs one error line) (upstream 2026-12-03)
- **Performance**: delayed ball kicks (`cvpmTrough`/`cvpmBallStack`) and the delayed flipper disable of `cvpmFlips2.TiltSol` no longer go through `Execute` (compiled on each call — a potential stutter at every ball release); the PinMAME timer no longer calls unset callbacks (`Lamp`/`PDLed`/`MotorCallback`, each raising and swallowing an error per update) and reads the `vpmMultiLights` master and the flipper solenoid number once (upstream 2026-12-03)
- **`Controller.vbs` 1.3**: `LoadVPinMAME` reports when VPinMAME cannot be loaded, and the `B2S.Server` fallback no longer relies on an error in `Is Nothing` (also for the standalone VBScript engine) (upstream 2026-12-03) → [B2S Backglass Server](../projects/B2S%20Backglass%20Server.md), [VPX Standalone](VPX%20Standalone.md)
- **`UltraDMD_Options.vbs` 1.1** (upstream 2026-12-07): the UltraDMD options (**full color, text color, size and position overrides**) are **VPX table options** now, set in the in-game UI **'Table Options'** page; `ShowDMDOptions` is kept for existing tables and only points to that page instead of opening its own dialog → [DMD](DMD.md)
- `SolOnAboveZero(68)`: solenoids whose modulated value may stay below half while on turn their `SolCallback` on at any value above 0 (with `UseVPMModSol = 2`)

## See Also

- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — The engine running these scripts
- [VPX Lights and Rendering](VPX%20Lights%20and%20Rendering.md) — Light element details
- [DMD](DMD.md) — DMD scripting interface
- [VPX Plunger Input](VPX%20Plunger%20Input.md) — Plunger script properties
- [B2S Backglass Server](../projects/B2S%20Backglass%20Server.md) — COM interface from scripts
- [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md) — consolidated 10.8/10.9 split
