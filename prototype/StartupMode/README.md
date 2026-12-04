# X1 configurable startup gate (Swift prototype)

This is **tested policy/source scaffolding**, not a replacement for the verified v2.0 app. Full Rust/Swift v2.0 sources are not in the public repository.

## Build/test

```bash
cd prototype/StartupMode
swift test
```

## Integration contract

1. In the **new** Swift menu-bar application's `applicationDidFinishLaunching`, call `MacStartupDialog.chooseMode()` on the main thread **before** starting any Rust/HID/MIDI/OSC/AX/System One helper. If nil, terminate without starting anything.
2. Create a `StartupModeGate`, call `choose(mode)`, then `plan(onlyController:)` if testing a single device in four-deck mode.
3. Pass the plan to the real Rust/controller supervisor. Select separate HID identities/MIDI mappings for each controller; never acquire one HID device twice.
4. Pass `plan.axDecks` to the existing Swift AX readers and use **mode-aware element discovery**. Do not run `ddj-bridge`'s automatic layout poller. Missing AX fields are unavailable; do not guess values.
5. Only render **Connect/Disconnect Waveforms** and zoom menu items if `plan.showWaveformMenu` / `plan.showWaveformZoom` permit it.
6. In **every** System One launch/connect path (menu action, saved preferences, helper supervisor and subprocess restart), call `plan.requireSystemOnePermission()`. Four-deck mode must never instantiate a System One endpoint. Two-deck mode never autoconnects.
7. The helper supervisor must separately handle stale System One processes from previous app sessions **before starting** and avoid killing unrelated processes or disconnecting a running djay session without explicit safe consent.
8. Save only a preference hint if desired; never skip the startup question. The mode is immutable until app restart.

## What is and is not implemented

Implemented: explicit startup mode dialog, immutable mode gate, controller deck-pair plans, per-mode AX deck list, menu permissions and hard System One permission check, unit tests.

Not implemented: wiring into the actual v2.0 app, physical HID selection/locking, Rust workers, djay MIDI mapping import, actual AX element readers, waveform helper process management, menu UI wiring, or Mac hardware validation.

No binaries are published by this prototype.
