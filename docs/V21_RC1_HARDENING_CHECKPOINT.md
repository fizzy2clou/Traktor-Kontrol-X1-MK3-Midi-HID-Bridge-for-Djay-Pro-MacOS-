# v2.1 RC1 integrated menu + shared HID — source candidate

2026-12-04. Candidate ZIP: `X1_v2.1_RC1_Integrated_Menu_Shared_HID_Source.zip` (SHA256 `6fa111c48c624cdd34b1bf9ec328c807a0abaca45962e32023470e6cdb1aaec7`). It is an isolated **source candidate**, not a public notarized release or a ready-built app.

RC1 derives directly from the user's hardware-confirmed `X1_v2.1_DEV_Integrated_Menu_Two_Deck_AX_Startup_Fix.zip`. No changes to the bridge's verified Rust event routing, MIDI, LED, OLED, OSC or Swift AX source, or the app's startup/Keep/Swap implementation. Four key files were byte-for-byte compared, and hashes are bundled in `RC_UNCHANGED_RUNTIME_SHA256.txt`.

**Hardening:** `BUILD_V21_DEV.command` now refuses to run if `x1-dual-shared-bridge`, `x1_dual_midi_test` or the assignment preview are active (previous check only covered menu app and legacy bridge). New `VERIFY_V21_RELEASE_CANDIDATE.py` validates mode selection wiring, independent endpoints, the Keep/Swap source path, loss-of-HID fail-closed path, direct AX startup readers, four-deck OSC isolation, and synthetic four-deck loop sizes 1/2/8/4, remembered loops, elapsed/progress calculation. Python/shell and ZIP integrity tests passed on the packaging machine. Native macOS Rust/Swift build has not run here.

**User validation known:** one physical X1, integrated menu two-deck mode works including proper initial loops; integrated four-deck mode works for either deck pair, including OLEDs, LED and MIDI. Four-deck correct AX startup loop sizes confirmed, and time/progress worked after restarting djay Pro.

**Not verified:** simultaneous two physical X1s, Keep/Swap/Cancel on real dual hardware, USB disconnect behavior under simultaneous ownership. Build signing uses ad-hoc signing; notarization and dependency notices still require release review. Retain v2.1 DEV app naming in this experimental source build until native verification.

To build, unzip the ZIP into a unique folder, navigate to `X1_v2.0_Source_Candidate/X1_v2.0_Integrated_Headless_Kit`, then run `bash BUILD_V21_DEV.command`. Roll back to the earlier hardware-verified ZIP upon regression. No public release should be tagged until checks pass.
