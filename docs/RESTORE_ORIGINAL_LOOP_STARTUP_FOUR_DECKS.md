# Restore original v2.0 loop initialization for all four decks — 2026-12-04

The owner observed the shared-HID four-deck live OLED test showing loop size 0 until adjustment, and correctly noted the original bridge initialized it properly. The original build kit's `patches/loop_compat.py` is the source of truth.

## Root cause

The standalone four-deck OSC reader `x1mk3-djay-bridge/macos/djay-osc.py` omitted the v2.0 helper's `self.last_loop_beats` persistence. Its `snapshot()` had a missing/None loop size initially, and the Rust renderer translated the missing field into 0. A subsequent placeholder experiment displaying `--` did not restore the original behavior.

## Correction

Isolated source ZIP `X1_v2.1_DEV_Shared_HID_Restored_Original_Loop_Startup.zip` derives from the previously hardware-verified four-deck live OLED source build and changes **only** the standalone OSC state class:

- `self.last_loop_beats = [4.0] * 4` in its constructor.
- On positive `loop_beats` updates, store the valid size for that deck; on zero values, reuse the remembered size.
- When `song/loaded = false`, reset track state but retain that deck's last valid size.
- When snapshotting, default `loop_beats` to the remembered size.

This ports the original two-deck behavior to four independent states. It does not modify the original Rust renderer, MIDI/LED logic, mappings, menu-bar app or v2.0 project.

## Validation

Ran Python synthetic tests: four initial sizes all equal 4, different per-deck updates (8, 0.5, 16, 2), unload persistence, zero fallback. Passed. Bash syntax and ZIP CRC passed. Native Rust build and real hardware still require the owner's verification.

Use `TEST_SHARED_HID_DUAL_MIDI.command` in the ZIP kit for isolated validation. Two-X1 physical concurrency remains unverified.
