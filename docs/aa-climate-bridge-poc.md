# POC: AA vehicle hardware climate channel + companion bridge

Branch `poc/vehicle-climate-bridge`, fork `iangabrielsanchez/open-headunit`.
Companion app: https://github.com/iangabrielsanchez/aa-climate-bridge

## The problem

Android Auto can draw a climate strip on the phone side - temperature, fan, airflow,
defrost, seats - but only when the head unit tells it the car supports climate and keeps
it posted on state. Real cars do that from the factory vehicle stack. An aftermarket
head unit has no such stack, and this one (2023 Geely Okavango, GKUI, Android 5.1) only
exposes climate over its own RPC binder.

So the state has to come from a companion app that already talks to the car.

## Contract

In `app/src/main/aidl/com/andrerinas/openheadunit/climate/`:

`IClimateBridge` - implemented by the companion APK as a bound service.

- `getCapabilities()` returns a bitmask: 1 temp, 2 fan, 4 airflow, 8 ac on/off, 16 defrost
- `registerListener(IClimateListener)` / `unregisterListener` / `requestState()`
- `setTemperature(zone, tempCenti)` - 0.01 C
- `setFanSpeed(zone, level)`
- `setAirflow(zone, mode)`
- `setAcOn(on)`
- `setDefrost(which, on)`

`IClimateListener.onClimateState(tempCenti[], fanLevels[], airflow[], acOn,
defrostFront, defrostRear)` - the bridge pushes state, one entry per zone
(0 driver, 1 passenger).

Only primitives in the AIDL, so it runs on API 22 without Parcelable plumbing.

## Open Headunit side

Not written yet. What it needs:

1. Bind the companion service by package and action (name it in a setting, or just try a
   known action).
2. On state push, map the zones onto the AA vehicle hardware climate messages and send
   them to the phone.
3. When the phone sends a set request, call the matching setter on the bridge.
4. Keep all of it behind a flag, and do nothing when no bridge is installed.

## Companion side

On the Geely the HVAC data is RPC 1881 group 17 (fan byte 13, airflow byte 16, left temp
byte 19, right temp byte 20) and written with 1886 subcodes 6 fan, 9 airflow, 12/13 temps,
17 rear power. The bridge app does exactly that and nothing else.

The Geely also has its own rear climate zone. AA's zone model is driver and passenger
only, so the POC maps the front zones.

## Still open

- Does the AA protocol version inside Open Headunit carry the car hardware climate
  messages at all? The APK only has the `Sensors.HvacData` protobuf.
- Is the climate strip on the phone still flag-gated? The 14.3 teardown showed it had to
  be forced on.
