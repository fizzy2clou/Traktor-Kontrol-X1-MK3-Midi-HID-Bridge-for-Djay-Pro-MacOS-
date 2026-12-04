# v2.1 shared-HID dual-MIDI prototype (2026-12-04)

The owner has hardware-tested the integrated **single-X1** 1/2 and 3/4 modes, separate djay mappings, corresponding BPM/deck telemetry, and confirmed that the inverted black-on-white 1/2 and 3/4 FX OLED assignment graphics display correctly. This checkpoint must remain intact.

## New isolated source test

An incremental ZIP `X1_v2.1_DEV_Shared_HID_Dual_MIDI_Test.zip` has been prepared from the latest verified single-X1 source package. It adds **only**:

- `x1mk3-djay-bridge/src/bin/x1_dual_midi_test.rs`
- `X1_v2.0_Integrated_Headless_Kit/TEST_SHARED_HID_DUAL_MIDI.command`
- `X1_v2.0_Integrated_Headless_Kit/README_SHARED_HID_MIDI_V21.md`

The existing `BUILD_V21_DEV.command`, original v2.0 and verified v2.1 app code are unchanged.

This standalone Rust binary implements a **single Encdr instance**, discovers up to two X1 MK3 devices, maps physical `DeviceId` values to distinct virtual `X1 MK3 Bridge 1/2 OUT` and `X1 MK3 Bridge 3/4 OUT` MIDI endpoints, keeps independent MENU bank states, and routes each device's button, encoder, and knob events to its respective endpoint. With two X1s it displays the user-confirmed FX OLED assignment graphics and Keep/Swap choice; **Swap requires no extra confirmation**, briefly displays exchanged numbers, then begins forwarding MIDI. It stops both endpoints on a USB disconnect. With one X1, a standalone selector chooses 1/2 or 3/4.

### Deliberately not yet integrated

This is a **MIDI and HID routing prototype**. It does not yet implement the dual supervisor's shared OSC/AX stream, independent full OLED deck telemetry, full feedback LED rendering, menu-bar startup/stop control, or System One. It must not be presented as a full dual-controller bridge or used during performances. The existing verified single-X1 app remains the supported development checkpoint.

The Rust executable was **not compiled in the Linux-based packaging environment**; it requires native Apple Silicon Cargo build and physical MIDI testing. File integrity, Rust brace/constant consistency, Bash script syntax and archive packaging were checked locally. Two-X1 concurrent hardware testing is still outstanding.

### One copy-paste build/test command

```bash
cd ~/Downloads && \
unzip -o X1_v2.1_DEV_Shared_HID_Dual_MIDI_Test.zip -d X1_v2.1_Dual_MIDI_Test && \
cd X1_v2.1_Dual_MIDI_Test/X1_v2.0_Source_Candidate/X1_v2.0_Integrated_Headless_Kit && \
bash TEST_SHARED_HID_DUAL_MIDI.command
```

The command blocks execution when the normal X1 bridge is active. This diagnostic does not build or replace `.app`.
