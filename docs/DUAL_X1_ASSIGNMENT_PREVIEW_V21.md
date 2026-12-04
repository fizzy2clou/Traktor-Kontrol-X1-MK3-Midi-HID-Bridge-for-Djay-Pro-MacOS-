# Dual-X1 FX OLED Keep/Swap assignment preview — 2026-12-04

The intended **final UX** is a four-deck startup visual assignment stage: if two X1s are connected, one shows **1 / 2** on its two FX screens, the other shows **3 / 4**. **Keep** begins bridging immediately; **Swap** reverses the OLED numbers, holds for one second, and begins bridging **without another confirmation**. One physical X1 retains the verified manual 1/2 vs 3/4 selection.

## Standalone hardware test now available

A separate **source ZIP** called `X1_v2.1_DEV_Dual_Assignment_Preview.zip` was prepared from the owner's verified single-X1 routing package. It adds:

- `x1mk3-djay-bridge/src/bin/x1_assignment_preview.rs`: Encdr diagnostic, 128×64 inverted-RGBA digit frames, virtual-free scan of up to two devices, FX OLED render, macOS Keep/Swap/Cancel dialog, one-second swap indication, fail-closed disconnect check.
- `X1_v2.0_Integrated_Headless_Kit/TEST_DUAL_X1_ASSIGNMENT.command`: separate `cargo test` + `cargo run --release --bin x1_assignment_preview`, refuses to run while a normal X1 app/worker is active.
- `README_DUAL_ASSIGNMENT_PREVIEW.md`: explicit test steps.

The standalone diagnostic **does not start the two-controller bridge**. It exits and releases devices after the preview. The prior working single-X1 application is not modified or installed over. With one connected device, the diagnostic displays 1/2 and acknowledges only; this is the current owner's available hardware test.

### Why not enable both controllers now?

The current Encdr `scan()` automatically opens **every matching X1**, and the legacy Rust code then takes the first discovered device. Launching two copies could fight over the devices. To launch two physical X1s safely, first implement independent device ownership or a **single shared Encdr instance dispatching events and OLED writes per DeviceId**, plus independent MIDI endpoints/deck state, exactly one OSC listener and independent Accessibility readers. Maintain disconnect safety, avoid any System One launch in four-deck mode, and validate with two X1s.

**Checks performed here:** source package ZIP integrity and Bash syntax. **Not verified:** Rust native Cargo compilation, macOS AppleScript execution, FX digit rendering on physical X1 hardware or any simultaneous two-X1 bridge operation.

This is an incremental milestone on draft PR #3, not part of published v2.0.
