# Parallel X1 MK3 bridge for djay Pro 6 Decks 3/4

## Goal
Run a **second**, separately installed menu-bar app and Rust HID-to-MIDI process alongside the verified v2.0 Decks 1/2 bridge. Use one **physical X1 MK3 per instance**; never let both processes acquire the same HID device. Do not change the working v2.0 installation.

## Target deployment

| Component | Existing instance | New instance |
| --- | --- | --- |
| Application | X1 djay Bridge (v2.0) | X1 djay Bridge Decks 3-4 (prototype) |
| Physical controller | X1 A (selected by stable HID identity) | X1 B (selected by stable HID identity) |
| djay decks | 1, 2 | 3, 4 |
| CoreMIDI virtual endpoint | X1 MK3 Bridge | X1 MK3 Bridge Decks 3-4 |
| MIDI map | Existing Two Banks | New Decks 3/4 Two Banks |
| Bundle identifier | Original, unchanged | Unique new bundle identifier |
| Config, state and caches | Existing paths | Separate paths |
| Launch/quit | Own menu app | Own menu app |

**Important:** On identical controllers, VID/PID is insufficient to distinguish devices. Enumerate USB locations/serial numbers where available, present an explicit controller-selection UI, and lock ownership. Handle USB replug deterministically; never fall back to the other instance's device.

## Required source changes

1. **Rust HID selection and ownership**: replace implicit first-matching-device selection with explicit device identity; prevent opening a device already owned by the other bridge. Fail closed with a useful diagnostic if selection fails.
2. **MIDI ports**: use per-instance virtual CoreMIDI port names so djay can load two separate mappings. Avoid forwarding the second instance's commands to the first.
3. **Deck indexes and mapping**: preserve physical note/CC controls and the modifier-1 normal/scheduled action scheme; produce a new djay Pro 6 mapping targeting turntables/decks 3/4, including play, loop, hotcues 1-8, Neural Mix, tempo, FX, sync, loading and skips. Check XML key paths and the exact djay target-deck representation against a djay-exported Decks 3/4 sample before assigning names. Do not assume simple string substitution handles all actions.
4. **Telemetry**: existing OSC listener uses UDP 127.0.0.1:10000 and provides Decks 1/2 information; a second process must not independently bind the same port. Prefer a *single shared OSC ingest* which distributes deck-specific state to independent clients over local IPC, or explicitly configured unique OSC outputs if djay supports them. Confirm Decks 3/4 telemetry is actually emitted. Distinguish AX Decks 3/4 BPM readings; do not duplicate Decks 1/2.
5. **Waveforms/System One**: connecting System One can unload decks/change audio routing. Do **not** start a second emulated receiver without proving the handshake and data stream support all four decks. Prefer one connection and a shared, read-only waveform cache tagged by deck; verify Decks 3/4 waveform telemetry exists. Never auto-reconnect during a set.
6. **Swift menu app**: use a second bundle identifier, application name, helper names, launch paths, log paths, cache paths, and process lifecycle configuration. No shared PID files or unconditional 'killall' commands. Distinguish menu-bar status clearly.
7. **Feedback**: independent OLED rendering, LED state, hotcue bank state, FX display, time/progress and zoom for Decks 3/4. Prevent cross-controller feedback.

## Milestone sequence

- **M1:** Both apps launch concurrently, distinguish the two physical controllers; separate MIDI ports; no shared-state collisions.
- **M2:** Verify Decks 3/4 mapping (normal + scheduled actions) in djay's four-deck mode; confirm every control stays on intended deck.
- **M3:** Validate Decks 3/4 telemetry and display availability; implement shared ingest if needed; preserve original Decks 1/2 fidelity.
- **M4:** Package independent .app, install/rollback guide, macOS security scan, and hardware test on an Apple Silicon Mac.

## Safety tests

- Plug in X1 A only, launch both apps: new app must not steal A or affect old app.
- Plug in both X1s, bind each explicitly, and swap USB order: deterministic ownership.
- Simultaneous use: Play/Cue, loops, scheduled hotcues, Neural Mix, FX, bank and LEDs on all four decks without leakage.
- Stop/restart either app: other controller keeps operating and retains state.
- Connect System One once *before loading tracks*, verify no unrequested reconnection.
- Disconnect/reconnect X1 B: A continues without any HID re-acquisition.
- Confirm different process names, bundle IDs, user state directories, MIDI endpoints and logs.

## Blockers before a compiled release

The repository currently documents v2.0 but does **not** contain the complete Rust/Swift buildable source; the local `X1_v2.0_Integrated_Headless_Kit` is needed. We also need to experimentally verify a djay Pro 6 Decks 3/4 MIDI export and telemetry behavior. This document is an implementation specification, **not** a claim of hardware-tested functionality.

## Reference
- [v2.0 architecture](V2_ARCHITECTURE.md)
- [djay Pro 6 Two Banks mapping](DJAY_PRO_6_MAPPING.md)
