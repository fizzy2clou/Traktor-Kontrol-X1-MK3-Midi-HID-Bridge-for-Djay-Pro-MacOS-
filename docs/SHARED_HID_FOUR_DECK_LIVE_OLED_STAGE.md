# Shared-HID four-deck live OLED stage — 2026-12-04

The owner reports successful MIDI control and correct LED feedback in the standalone shared-HID prototype for Decks 3/4. Remaining OLED displays still showed assignment numbers 3 and 4, as expected: the LED stage had not started the live display pipeline.

## Next experimental ZIP

`X1_v2.1_DEV_Shared_HID_Live_OLED_OSC_4Deck_Source.zip` extends the **separate** `x1_dual_midi_test.rs` prototype. It does not modify the working v2.0/v2.1 full bridge or the user's saved djay MIDI maps.

- Keeps one Encdr HID instance for up to two X1s, separate controllers, Keep/Swap, distinct MIDI OUT and IN endpoints and LED feedback.
- After assignment, initializes every attached controller's center, two LOOP and two FX OLEDs; eliminates indefinite 1/2 or 3/4 assignment display.
- Uses one shared `macos/djay-osc.py` subprocess with paths and snapshots expanded to absolute decks 1–4. Each controller receives only its assigned pair's snapshots.
- Reuses the existing original `display.rs`, `bpm_display.rs`, `fx_display.rs`, and `center_logo.rs` renderers, independent frame caches and tempo-display timers per X1.
- Four-deck mode deliberately does **not** enable waveforms or System One. Decks 3/4 use OSC BPM (live AX helper presently only supports 1/2).
- OSC must be enabled in djay Pro > Settings > Advanced. On missing OSC data, neutral NO TRACK loop screens remain rather than assignment digits.

## Testing and limitations

```bash
cd ~/Downloads && \
unzip -oq X1_v2.1_DEV_Shared_HID_Live_OLED_OSC_4Deck_Source.zip -d X1_v2.1_Live_OLED_Test && \
cd X1_v2.1_Live_OLED_Test/X1_v2.0_Source_Candidate/X1_v2.0_Integrated_Headless_Kit && \
bash TEST_SHARED_HID_DUAL_MIDI.command
```

The Python OSC parser passed syntax and a 4-deck synthetic snapshot smoke test. Shell syntax, source checks and ZIP CRC integrity passed. The new Rust source **was not compiled on macOS in the packaging environment** and needs the owner's native-build/hardware verification. Complete menu-bar app integration, bidirectional LED/OLED fidelity audit, and concurrent hardware operation with two physical X1s remain outstanding. Experimental only, not performance-ready.
