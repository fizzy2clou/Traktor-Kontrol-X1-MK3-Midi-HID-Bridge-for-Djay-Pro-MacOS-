# v2.1 RC2 — community test source release

**Status (December 4, 2026):** Owner-tested with one X1 MK3 on Apple Silicon macOS. Source distribution has been prepared as `X1_v2.1_RC2_Public_Source_With_Notices.zip` (SHA-256: `230d22da72246a2c3f2998d94b5343486f2514f552deffeb8c92014d16f55ac8`). **The ZIP is not yet attached to a GitHub Release**; do not announce a downloadable GitHub release until an asset exists.

This is a **source package**, not a prebuilt, signed or notarized app. The download must contain the Rust/Cargo project, vendored Encdr, Swift menu-bar sources, mapping files, required build scripts and complete third-party notices. Follow the source archive's `GITHUB_RELEASE_NOTES_V21_RC2.md` and its build instructions. Run `bash BUILD_V21_DEV.command` from the `X1_v2.0_Source_Candidate/X1_v2.0_Integrated_Headless_Kit` directory; a separate app is built into Downloads.

## Startup behavior

Every launch: choose **2 Decks** or **4 Decks**. Two-deck mode retains original MIDI, LEDs, OLEDs, AX/OSC and optional manual System One waveforms.

Four-deck mode detects one or two X1s (no System One). It shows **1 / djay / 2** on the first and **3 / djay / 4** on the second, if connected, then shows **Keep / Swap / Cancel**.

- **One X1:** Keep controls Decks 1/2; Swap changes the displayed OLEDs to 3/4 and controls Decks 3/4; Cancel aborts.
- **Two X1s:** Keep uses 1/2 + 3/4; Swap exchanges their assignments, displays updated numbers, and starts automatically; Cancel aborts.
- The shared HID runtime uses distinct virtual CoreMIDI OUT/IN pairs for Decks 1/2 and Decks 3/4, independent LED/OLED feedback, and four-deck OSC and direct AX startup metadata.
- Hardware disconnect should fail closed rather than silently reassigning decks.

## Verification, caution and community testing

**Owner tested:** one X1 with 2-deck mode and 4-deck mode in both deck-pair choices; unified Keep/Swap confirmation; actual loop-size initialization; live OLED time/progress, LEDs and MIDI mappings.

**Not tested:** simultaneous operation with two physical X1s, actual dual-device Swap OLEDs, and disconnect safety while using two physical devices. These features are experimental, offered for volunteer debugging without a support or success guarantee. Do not test on stage.

**Important:** manually connecting the optional System One waveform receiver in 2-deck mode may unload djay decks or affect audio routing; enable before loading tracks.

For a dual-device bug, report macOS/djay versions, physical USB topology, Keep/Swap choice, visible OLED deck numbers, MIDI endpoints, controller-specific MIDI/LED/OLED symptoms and sanitized logs. Do not include personal media metadata, home paths or other sensitive data.

The project is unofficial and not affiliated with Native Instruments or Algoriddim. Preserve source licenses and `THIRD_PARTY_NOTICES`. The combined Rust bridge is GPL-3.0-or-later due to Encdr; upstream and original code retain their applicable terms.

## Publication checklist

1. GitHub repository owner creates a **pre-release** tagged `v2.1-rc2` at the intended source commit and explicitly marks **pre-release**.
2. Upload **`X1_v2.1_RC2_Public_Source_With_Notices.zip`** as a GitHub Release asset. Verify SHA-256 `230d22da72246a2c3f2998d94b5343486f2514f552deffeb8c92014d16f55ac8`.
3. Paste release notes from `GITHUB_RELEASE_NOTES_V21_RC2.md`. Confirm download actually works before linking from the repository README.
4. Keep v2.0 release assets available for rollback. Never claim a prebuilt app or a fully validated two-controller rig.
