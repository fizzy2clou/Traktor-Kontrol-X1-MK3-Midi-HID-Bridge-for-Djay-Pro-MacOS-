# v2.1 single-X1 four-deck routing experiment — December 4, 2026

The owner confirmed that djay Pro 6 displays **both** virtual MIDI port names `X1 MK3 Bridge 1/2 OUT` and `X1 MK3 Bridge 3/4 OUT` in the prior temporary CoreMIDI test. This is enumeration verification, not yet physical MIDI control.

## Current development source candidate

Built from the owner-supplied published v2.0 source ZIP and the latest validated MIDI-name patch. The accompanying source ZIP (provided in the conversation) has two additional staged patch scripts: `patch_single_x1_menu_v21.py` and `patch_single_x1_routing_v21.py`. They are applied by `BUILD_V21_DEV.command` after previous v2.0/2.1 staging patches and prior to the native compilers.

- On every application launch, choose 2 Decks or 4 Decks. In 4 Decks, explicitly choose **one X1 controls 1/2** or **one X1 controls 3/4**, fixed for the run.
- 2-deck path retains the existing `X1 MK3 Bridge OUT` port and manual System One waveform option.
- Four-deck 1/2 port: `X1 MK3 Bridge 1/2 OUT`; four-deck 3/4 port: `X1 MK3 Bridge 3/4 OUT`; MIDI feedback ports end in `IN`. Separate djay mapping per endpoint controls actual MIDI target decks.
- Four-deck mode starts exactly **one** Rust HID worker, not two; it does **not** claim support for two X1s yet.
- Mode-specific `X1_DECK_BASE` (1 or 3) filters and normalizes djay OSC messages for the selected physical pair to two logical slots for existing Rust screen logic; it modifies the read-only live AX BPM parser to seek exact Deck 1/2 or Deck 3/4 AX labels. Missing Deck 3/4 telemetry remains missing; the code must not silently reuse 1/2.
- System One receiver/menu are inaccessible in four-deck mode; Rust also ignores the cached 1/2 waveform data in four-deck mode. The center OLED therefore shows the djay logo, not an untrusted waveform.
- Native Rust/Swift builds and real djay mapping behavior have **not** been validated for this candidate. Python syntax, script anchor tests, Bash syntax, archive integrity, and synthetic OSC Decks 3/4 vs 1/2 filtering checks passed locally.

## Remaining blockers

1. Build/test the candidate on Apple Silicon with a single X1, testing both 1/2 and 3/4 assignment on separate launches and checking virtual port names.
2. Verify what djay Pro 6 actually emits for OSC turntable3/4 and how its Accessibility labels appear in four-deck layout; adjust parsers based on captures rather than assuming.
3. Create/export a custom djay Pro 6 mapping for `X1 MK3 Bridge 3/4 OUT`; the supplied v2.0 mapping targets only decks 1/2 and is not automatically converted.
4. Implement physical unique-HID selection, concurrent X1 supervision, one shared OSC receiver and coordinated AX data readers for two simultaneously connected X1 units.
5. Improve four-deck status/labels on OLED and validate all controls, sync, loops, scheduled triggers, feedback, meters and hotcue banks.

This work belongs on **draft PR #3**, not `main` or the published v2.0 release. No compiled .app is included with the source candidate.
