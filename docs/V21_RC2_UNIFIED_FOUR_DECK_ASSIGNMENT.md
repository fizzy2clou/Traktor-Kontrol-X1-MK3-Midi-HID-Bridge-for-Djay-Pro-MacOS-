# v2.1 RC2 — unified four-deck controller assignment

2026-12-04. User confirmed RC1 works with one X1 in 2 Deck mode and in both four-deck pair configurations. RC2 source candidate: `X1_v2.1_RC2_Unified_4Deck_Assignment_Source.zip` (SHA256 `8f5d61a01c645510d0a1705f2f492cce1b457bdb7028983d3af07446c3d15145`).

## Updated four-deck startup contract

1. User chooses **2 Decks** or **4 Decks** on every launch; two-deck mode is unchanged.
2. Four-deck shared-HID binary scans one or two physical X1 MK3s. It rejects zero and more than two.
3. It paints the **first recognized** X1 OLEDs with 1 / djay / 2 and (if present) the **second recognized** X1 with 3 / djay / 4. It waits for queued HID frames to settle.
4. Both one- and two-device paths show **Keep / Swap / Cancel** via macOS dialog.
   - One: Keep => 1/2; Swap => change OLEDs and control 3/4; Cancel => abort before MIDI endpoints are opened.
   - Two: Keep => first 1/2 and second 3/4; Swap => first 3/4 and second 1/2; Cancel => abort before MIDI endpoints are opened.
5. Swap paints updated OLED numbers, waits for screen queues, pauses 1 second, and begins MIDI+OSC+LED+live OLED operation with no second confirmation.
6. Disconnection fails closed; no competing HID preview process opens the same devices.

## Scope and validation

Changed only `src/bin/x1_dual_midi_test.rs`, release-candidate static contract test, and RC2 explanatory notes, relative to hardware-verified RC1. Added Rust unit coverage for single Keep/Swap, double Keep/Swap, Cancel and invalid initial assignments. Source-contract verification including AX and OSC state tests and Bash syntax passed; ZIP CRC passed. Native Rust/Swift build must run on the user's Apple Silicon Mac. **Two physical X1 simultaneous operation remains untested.** No changes to legacy two-deck mode, System One waveforms, MIDI mapping, LED and live OLED logic or correct AX startup initialization.

## macOS build

```bash
cd ~/Downloads && \
unzip -oq X1_v2.1_RC2_Unified_4Deck_Assignment_Source.zip -d X1_v2.1_RC2_Assignment_Test && \
cd X1_v2.1_RC2_Assignment_Test/X1_v2.0_Source_Candidate/X1_v2.0_Integrated_Headless_Kit && \
bash BUILD_V21_DEV.command
```
