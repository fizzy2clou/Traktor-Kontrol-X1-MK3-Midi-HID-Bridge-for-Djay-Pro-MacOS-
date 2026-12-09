# v2.1 RC2 — community test release (verified December 9, 2026)

> **Superseded for the next distribution:** A new **v2.1** menu-dialog foreground-fix build, with all three X1 MK3 MIDI mappings, has been packaged and owner-tested but is awaiting GitHub Release upload. See [v2.1 menu-dialog fix release notes](V21_MENU_DIALOG_FIX_RELEASE.md) and [current installation guidance](INSTALLATION.md). The older RC2 asset and checksum details below document the previous release, not the newest prepared package.

**Release:** [v2.1 RC2 prerelease](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.1-rc). The owner verified operation with **one X1 MK3**, including 2-deck mode, either four-deck assignment, Keep/Swap, loop startup, and MIDI/LED/OLED state. **Simultaneous use of two physical X1 controllers remains untested.**

## Previous RC2 compiled app (historical)

**Status:** The correctly replaced RC2 compiled ZIP was verified against GitHub asset metadata; the new v2.1 menu-dialog-fix packages are documented separately and are not yet uploaded.

- **Intended filename:** `X1_v2.1_RC2_Compiled_macOS26_Compatible_With_Notices_REVIEW.zip`
- **SHA-256 of supplied ZIP:** `b2b93661cddcdbe5660ad975c685bfbe1618bfb08bef488cf9626a44b748826a`
- **ZIP integrity:** Passed.
- **Confirmed included mappings:**
  - `X1 MK3 Bridge Two Banks.djayMidiMapping`
  - `X1_MK3_Bridge_Decks_1-2.djayMidiMapping`
  - `X1_MK3_Bridge_Decks_3-4.djayMidiMapping`

The RC2 compiled bundle is intended for Apple Silicon, uses an ad-hoc signature, and is not notarized. The owner successfully launched the deployment-target-corrected build on macOS 26.7.3; this newly supplied archive has not been independently launched on another Mac. The project is not guaranteed for every Mac configuration; two X1s simultaneously remain unverified.

**Installation:** Once the corrected ZIP is uploaded, use the exact mapping associated with the chosen deck pair and virtual MIDI endpoint. See [installation instructions](INSTALLATION.md). Until the GitHub checksum matches the intended archive, the compiled asset should not be advertised as the corrected download.

## Current source and older misplaced archive

**Current developer source:** [`X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip`](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip) — SHA-256 `20cab607215088ab055354a46c995d8cfe0f681b5e250a3b7fbbd6ae15f9b9fb`, **uploaded to v2.1 RC2**. Includes the macOS 13 deployment target and bundled executable validation.

**Older misplaced asset:** [`X1_v2.1_RC2_AX_BPM_Time_Display_Menu_BUILD_FIX.zip`](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.1_RC2_AX_BPM_Time_Display_Menu_BUILD_FIX.zip) is a December 7 RC2 source archive attached to the v2.0 Release. It predates the deployment-target fix, so avoid it for macOS 26 builds. The original December 4 RC2 source archive has been removed from the v2.1 RC2 Release.

## Live BPM and OLED time display (latest RC2 update)

- **Four-deck mode:** live Accessibility BPM monitor covers **Decks 1–4**, with OSC BPM retained as a fallback. The original two-deck AX BPM monitor is unchanged.
- **Menu item:** **Show remaining track time**, checked by default. Checked shows a negative remaining-time value such as `-03:14`; unchecked shows elapsed time such as `01:46`. The setting applies to both outer time OLEDs of every connected controller, in **2-deck mode** and **4-deck mode** (one or two X1s).
- The menu can be toggled while the bridge is running, without restarting djay or reconnecting the controller. The menu app remembers the preference with macOS UserDefaults. The workers poll a process-scoped setting file; if unavailable, they default to remaining time.
- Track progress bars, loop-size initialization, MIDI mappings, LEDs, assignment confirmation, and optional two-deck System One waveforms are not intentionally changed by the time-display update.
- The owner reports that the corrected build is working. This is not an independent multi-Mac certification, and **two physical X1s simultaneously remain unverified**.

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

## Maintainer release housekeeping

1. Replace the wrong compiled GitHub Release ZIP with the intended `X1_v2.1_RC2_Compiled_macOS26_Compatible_With_Notices_REVIEW.zip` file and verify SHA-256 `b2b93661cddcdbe5660ad975c685bfbe1618bfb08bef488cf9626a44b748826a` against the live asset metadata.
2. Update the GitHub Release description after the replacement; do not publish the wrong binary filename or checksum.
3. The latest deployment-target-fixed source ZIP is already attached to v2.1 RC2. The older December 7 v2.1 source ZIP remains incorrectly attached to v2.0 and can be removed or moved. Preserve the original v2.0 binary.

The `main` branch primarily contains documentation and notices; the current application source is distributed as a Release ZIP. Simultaneous dual-X1 use remains a community experiment.
