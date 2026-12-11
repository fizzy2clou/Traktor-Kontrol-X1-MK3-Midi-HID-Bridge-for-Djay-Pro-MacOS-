# Shared-HID per-device MIDI feedback LED milestone — 2026-12-04

## Hardware confirmation to date

The owner confirmed that the standalone shared-HID prototype with matching CoreMIDI OUT/IN endpoints starts, the pre-existing Decks 3/4 MIDI mapping **automatically populates** in djay Pro, and MIDI commands control Decks 3 and 4. The LED behavior was not yet correct. Only one physical X1 is currently available, so actual concurrent two-unit operation is unverified.

## New isolated source artifact

`X1_v2.1_DEV_Shared_HID_Dual_LED_Feedback_Source.zip` derives from the working MIDI identity prototype. Its standalone `x1_dual_midi_test` binary now:

- Preserves one Encdr HID owner, per-device deck assignment, Keep/Swap and output endpoints.
- Stores **distinct feedback data, dirty flags and LED caches for each physical DeviceId**.
- Subscribes to the matching `X1 MK3 Bridge 1/2 IN` or `X1 MK3 Bridge 3/4 IN` endpoint and parses channel-1 Note On/Off and RGB CC 80..109, with the same protocol rules as the known-good bridge.
- Reuses the known-good bridge's unchanged `update_leds`, `hotcue_palette_rgb`, `button_idle_value` and `set_led_if_changed` logic for physical LED feedback.
- Refreshes the corresponding controller only, including its independent MENU second-bank state; local SHIFT brightness changes immediately.
- Retains the verified existing djay mappings and full app build pipeline untouched.
- Corrects the previous C diagnostic reporter's broken newline literal.

## Testing

```bash
cd ~/Downloads && \
unzip -o X1_v2.1_DEV_Shared_HID_Dual_LED_Feedback_Source.zip -d X1_v2.1_Dual_LED_Test && \
cd X1_v2.1_Dual_LED_Test/X1_v2.0_Source_Candidate/X1_v2.0_Integrated_Headless_Kit && \
bash TEST_SHARED_HID_DUAL_MIDI.command
```

Check mapping auto-association and Play/Cue/Sync/FX/hotcue LED feedback in the separate 3/4 pair with one X1. Confirm 1/2 afterward; do not run both processes concurrently.

**Remaining:** live deck OLED telemetry, shared OSC/AX four-deck state, menu-bar supervisor integration, complete FX feedback behavior beyond standard MIDI LEDs, and physical two-X1 simultaneous testing. This is **not** a release or production-ready combined bridge. The ZIP passed shell syntax, source assertions, archive CRC; native macOS Rust compilation and hardware LED behavior are not verified.

The stable v2.0 and owner-verified one-X1 v2.1 build remain unchanged.
