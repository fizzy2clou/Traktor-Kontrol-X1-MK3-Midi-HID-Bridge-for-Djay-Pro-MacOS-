# v2.1 integrated assignment startup — safe intermediate build (2026-12-04)

The owner confirmed the standalone X1 FX screen digits and center djay logo render correctly on one physical X1: **black on white**, with centered digits. This is hardware-verified **for the preview**, not proof of two simultaneous devices.

A development source ZIP, `X1_v2.1_DEV_Integrated_OLED_Assignment_Safety_Source.zip`, integrates the preview into the **separate** v2.1 DEV startup/build process. Build it on Apple Silicon; **the integrated Mac app has not yet been compiled or hardware-tested**.

- In **2 Decks**, the original endpoint and manual waveform logic are retained; the OLED preview helper is not run.
- In **4 Decks with one X1**, select Decks 1/2 or 3/4, show the matching black-on-white numbers and djay logo briefly, release the HID device, then launch the previously working single-X1 worker with the matching CoreMIDI mapping. System One is prohibited.
- In **4 Decks with two X1s**, the helper shows Decks 1/2 and 3/4, offers **Keep/Swap/Cancel**, and shows swapped numbers for one second after Swap with no second confirmation. **The application then explicitly stops instead of starting any MIDI workers.** That is intentional: simultaneous two-device HID ownership and separate shared OSC/AX routing are not yet implemented.
- In the worker itself, an extra guard rejects zero or multiple X1 devices, preventing accidental first-device capture if the physical device count changes after the preview.
- The build now recompiles the staged Rust worker **after** its Deck 3/4/AX/waveform-safety source patch, avoiding packaging a stale Rust binary.

Source changes are staged via `patch_assignment_startup_v21.py`, `patch_single_hid_guard_v21.py`, modifications to `BUILD_V21_DEV.command`, and adapted `src/bin/x1_assignment_preview.rs`. No published v2.0 binary/source release was changed. The source ZIP is not a compiled application.

**Validation in this environment:** actual archive member/integrity check (417 files), Python patch anchor tests, Python syntax, and build-script Bash syntax. **Not verified:** native Cargo/Swift compile, runtime handoff, dual-controller physical tests, any simultaneous two-X1 operation.

**Next engineering step:** implement one shared Encdr device manager, distinct per-physical-DeviceId MIDI outputs and feedback, one OSC listener feeding each deck pair, independent 1–4 AX readers, and coordinated shutdown/USB disconnect behavior; then remove the dual-worker safety stop. The draft PR should remain unmerged until hardware validation.
