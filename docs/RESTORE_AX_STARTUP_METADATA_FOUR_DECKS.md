# Preserve original AX startup metadata in shared-HID four-deck mode

Date: 2026-12-04. After the owner noticed a regression in loop-size initialization, a source comparison confirmed that the original v2.0 build has **two** complementary mechanisms: one-time `DjayStartupMetadataOnce.swift` Accessibility reading and OSC persistence with a 4-beat fallback. An earlier four-deck stage restored only the fallback, not the actual AX value.

## Isolated candidate package

`X1_v2.1_DEV_Shared_HID_Restored_AX_Startup_4Deck.zip` adds:

- `x1mk3-djay-bridge/macos/x1-loop-ax-once.swift`, forked from the original build kit's Swift helper, recognizing AX descriptions for Decks 1 through 4, bounded discovery, no requirement to detect hidden decks 3/4 when only 1/2 are available.
- `x1mk3-djay-bridge/macos/djay-osc.py` one-time seed before receiving packets, applying valid AX loop beats/title/elapsed/remaining/progress independently for each of four deck states. AX loop sizes also update `last_loop_beats`. Original OSC and last-loop persistence remain active for all decks.
- `TEST_SHARED_HID_DUAL_MIDI.command` compiles the Swift helper locally with `swiftc` before running Cargo.
- `README_RESTORED_AX_STARTUP_4DECK.md` explanatory notes.

The approved MIDI mappings, independent CoreMIDI OUT/IN endpoints, per-controller LED feedback, shared HID input and live OLED Rust renderers are unchanged. The stable v2.0 and user-verified single-X1 v2.1 build are unchanged.

## Limitations

Whether Decks 3/4 can be discovered through AX depends on what djay exposes in the active layout. This implementation doesn't hallucinate inaccessible values; OSC/remembered values cover missing fields. The one-time helper uses Terminal Accessibility permissions in standalone testing; full menu-bar integration needs to handle permissions for the app. The standalone test has **not** been natively built or tested with a physical X1 for this patch, and two-controller hardware validation remains outstanding. No System One in four-deck mode.

## Validation

Python AST compilation and synthetic four-deck OSC loop state tests passed. Shell syntax and ZIP CRC passed. Native Swift/Rust compile and AX semantics require owner testing.
