# VPX Accelerometer Input

Accelerometer input in [Visual Pinball X](../projects/Visual%20Pinball%20X.md) translates physical cabinet nudging from [pincab](Pincab%20Setup.md) controllers into in-game ball physics. Two approaches exist: traditional acceleration-based and the newer velocity-based method.

## Acceleration-Based (Traditional)

The controller reports raw instantaneous accelerations. The microcontroller scales values and applies auto-calibration. VPX applies acceleration each time step: `velocity += acceleration`.

**Problems:**
- Asynchronous USB resampling causes over/under-counting (~10% frequency mismatch in practice)
- Can miss peak values or count the same sample twice
- Causes velocity accumulation/drift requiring "Nudge Filter"
- Inconsistent gain tuning experience

## Velocity-Based (Recommended)

The controller performs integration internally: `velocity = Σ(acceleration × Δt)`. VPX reads instantaneous velocity instead of raw acceleration.

**Advantages:**
- Eliminates aliasing problems — correct velocity regardless of USB polling misalignment
- High-frequency device sampling (up to 1000 Hz) for more accurate integration
- No drift accumulation — every USB read is instantaneous state, not a running total
- Overcomes the fundamental limitation of asynchronous PC-based integration

### Device-Side Filtering
- **DC removal**: Subtracts constant bias/gravity component
- **Noise filtering**: Hysteresis/jitter filtering preferred over dead zones
- **Friction filtering**: Gentle attenuation with ~2 second half-life (feels natural)

### Compatible Devices
- **Pinscape KL25Z**: X/Y = accelerations, RX/RY = velocity
  - ⚠️ CONFLICT (secondary source): the community Pinscape guide's gamepad mapping puts acceleration on **`rx`/`ry`** and velocity on **`x`/`y`** ("These setup instructions also work for the KL25Z") — while the same guide states axis choice is **arbitrary** (each reading just needs a distinct axis)
    ([raw/ExternalWikis/dekay-vpinball-wiki/repo/Pinscape-KL25Z-and-Pinscape-Pico-Controllers.md](https://github.com/dekay/vpinball-wiki/wiki/Pinscape-KL25Z-and-Pinscape-Pico-Controllers) — Primary: the axis convention above. Both work; do not "fix" one convention into the other
- **Pinscape Pico**: `nudge.x`/`nudge.y` (acceleration) and `nudge.vx`/`nudge.vy` (velocity)

The KL25Z generation documented in the [Pinscape Build Guide](../sources/Pinscape%20Build%20Guide.md) also stresses cabinet mounting details: mount the board flat, square with the cabinet, close to the front, and firmly attached so the accelerometer tracks cabinet motion accurately.

### Setup in VPX (10.9.0 in-game sensor dialogs)

The nudge sensors are configured **while playing**, in the in-game menu: **Nudge & Tilt Settings** → **Add a new nudge sensor** (or select an existing one). Adding the sensor enables it and changes apply immediately ([raw/VPX/repo/docs/Accelerometer Velocity Input User Guide.md](https://github.com/vpinball/vpinball/blob/master/docs/Accelerometer%20Velocity%20Input%20User%20Guide.md), rewritten upstream 2026-11-27):

1. **Nudge Sensor Type**: **Intent Sensor**, or **Cabinet Sensor** for a high-frequency, low-latency, noise-free sensor in a real cabinet (velocity axes are not offered for the **Game Controller** type — see the game-controller nudge mode in [Visual Pinball X](../projects/Visual%20Pinball%20X.md))
2. **Side velocity sensor** / **Front velocity sensor**: select the axes carrying the **velocity** readings (KL25Z: `RX`/`RY`; Pinscape Pico: the axes assigned to `nudge.vx`/`nudge.vy`)
3. **Sensor unit**: velocities must be in m/s — for Pinscape pick **0.2048 m/s [Pinscape nudge velocity]**, otherwise set the **Unit scale** (default 1)
4. Optional: also map **Side/Front acceleration sensor** (unit 1/2/4/8 Gravity or a custom m/s² scale). With both channels mapped, **VP calibrates the gain between the two channels and combines them** — no manual gain fiddling
5. **Nudge Strength** (0-200%, default 100%) scales the sensor's effect; **Cabinet Weight** (Cabinet Sensor only, default 113 kg) converts measured acceleration into force on the simulated cabinet
6. Orientation: map the axis that moves with side-to-side nudges to **Side**, front-to-back to **Front**, and enable **Reversed axis** if a direction is inverted. The sensor page **plots the readings live**, which is how to check directions and scale

Community addenda from the 10.8→10.9 transition guide (2026-12-05, [raw/ExternalWikis/dekay-vpinball-wiki/repo/Transitioning-to-10.9-from-a-10.8-Install.md](https://github.com/dekay/vpinball-wiki/wiki/Transitioning-to-10.9-from-a-10.8-Install)) — see [VPX 10.8 to 10.9 Migration](VPX%2010.8%20to%2010.9%20Migration.md):

- **Emulated tilt plumb** at the bottom of the first Nudge & Tilt page should be turned **off** when a real tilt bob is connected (leave it on otherwise)
- **Cabinet Weight** is described as the most consequential cabinet setting: too low yields weak nudges, too high yields wildly strong ones — estimate the fully loaded cabinet
- The **acceleration Sensor Unit** must match the range configured in the controller's own firmware/utility: Classic Pinscape defaults to **1 gravity**, Pinscape Pico and others to **2 gravity** ("Dynamic Range" in the Pinscape Config Tool, per [Pinscape Pico](Pinscape%20Pico.md)); the unit scale is adjusted automatically once the unit is declared
- **Velocity readings are only available from Pinscape, Pinscape Pico, and some Dude's Cab beta firmwares** as of the guide — mapping a velocity sensor the controller does not report is explicitly warned against; on Pinscape the joystick axis format must be set to **X/Y/Z + Rx/Ry/Rz Velocity** to expose them

The pre-10.9 checklist ("Analog Nudge Input is Velocity", unchecking "Enable Nudge Filter", X/Y gain percentages, board-mounted-face-up + accelerometer rotation) is the historic Windows-editor UI; the equivalent choices are the sensor type, unit, and orientation fields above.

## See Also

- [Pinscape Pico](Pinscape%20Pico.md) — Pico nudge mapping (2-G acceleration unit, 0.2048 m/s velocity unit)
- [VPX Debugging](VPX%20Debugging.md) — Nudge/physics regression bisection
- [Visual Pinball X](../projects/Visual%20Pinball%20X.md) — The engine handling nudge input
- [Open Pinball Device](Open%20Pinball%20Device.md) — New HID interface for accelerometer
- [VPX Plunger Input](VPX%20Plunger%20Input.md) — Related input system for plunger
- [VPX Latency](VPX%20Latency.md) — Input latency considerations
- [Pinscape Controller](../projects/Pinscape%20Controller.md) — Common accelerometer-based cabinet controller
- [VPX 10.9 Overhaul](VPX%2010.9%20Overhaul.md) — consolidated 10.8/10.9 split
