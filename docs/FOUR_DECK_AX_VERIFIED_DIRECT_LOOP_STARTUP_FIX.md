# Verified four-deck AX loop labels; synchronous startup fix (2026-12-04)

The hardware owner supplied a focused Accessibility report for djay Pro in four-deck layout. It reports trusted AX and one `Decks` group with 457 direct children. Verified controls:

| Deck | AXDescription | AXTitle | Direct child index |
|---|---|---|---|
| 1 | Loop, Deck 1 | 1 Beat | 65 |
| 2 | Loop, Deck 2 | 2 Beats | 207 |
| 3 | Loop, Deck 3 | 8 Beats | 289 |
| 4 | Loop, Deck 4 | 4 Beats | 423 |

Earlier `x1-loop-ax-once.swift` called `discover()` asynchronously from `snapshots()`, returning a cached empty snapshot before discovery completed; it also did an expensive recursive 4000-element scan. The standalone bridge thus received no initial AX loop value and used its four-beat fallback.

## New isolated test source ZIP

`X1_v2.1_DEV_Shared_HID_Direct_AX_Loop_Startup_Fix.zip` changes **only** `x1mk3-djay-bridge/macos/x1-loop-ax-once.swift`, plus an explanatory README:

- One-time **synchronous** AX discovery before snapshots are emitted
- Directly traverse main window's `Decks` group and match `Loop, Deck N`, using `kAXTitleAttribute` to read beats
- Preserve original title/time extraction and bounded recursive fallback for UI layouts without a direct `Decks` group
- Print `[AX-LOOPS] direct startup discovery: 1=... 2=... 3=... 4=...` to the OSC helper stderr
- Gate discovery readiness on available loop values, not unrelated title/time fields
- Preserve all other MIDI, LED feedback, live OLED, OSC, menu-bar, v2.0 sources and mappings unchanged

`swiftc -frontend -parse`, Bash syntax, ZIP CRC and changed-file audits passed in the packaging environment. A native macOS compiler and AX hardware test are still required. The single-X1 app remains preserved; do not claim this test provides a complete menu-bar or two-device hardware confirmation.

## User test

Run the ZIP's `TEST_SHARED_HID_DUAL_MIDI.command` and verify 1/2 and 3/4 initial OLED loop values match actual AX titles (1,2,8,4 for the reported setup) without touching an encoder.
