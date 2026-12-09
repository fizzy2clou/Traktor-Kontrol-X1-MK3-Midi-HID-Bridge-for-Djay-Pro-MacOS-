# v2.1 RC2 — community test release (verified December 9, 2026)

> **Historical RC2 reference only.** The current v2.1 menu-dialog fix with all three mappings has now been **uploaded and checksum-verified** under the existing [`v2.1-rc` prerelease](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.1-rc). The previous RC2 ZIPs on that release have been replaced. See [current v2.1 release notes](V21_MENU_DIALOG_FIX_RELEASE.md) and [installation guide](INSTALLATION.md). The asset and checksum details below describe superseded versions and are not download instructions.

**Release:** [v2.1 RC2 prerelease](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.1-rc). The owner verified operation with **one X1 MK3**, including 2-deck mode, either four-deck assignment, Keep/Swap, loop startup, and MIDI/LED/OLED state. **Simultaneous use of two physical X1 controllers remains untested.**

## Previous RC2 compiled app (historical)

**Status:** Superseded RC2 binary, previously checksum-verified; it is no longer an asset of the current `v2.1-rc` release.

- **Intended filename:** `X1_v2.1_RC2_Compiled_macOS26_Compatible_With_Notices_REVIEW.zip`
- **SHA-256 of supplied ZIP:** `b2b93661cddcdbe5660ad975c685bfbe1618bfb08bef488cf9626a44b748826a`
- **ZIP integrity:** Passed.
- **Confirmed included mappings:**
  - `X1 MK3 Bridge Two Banks.djayMidiMapping`
  - `X1_MK3_Bridge_Decks_1-2.djayMidiMapping`
  - `X1_MK3_Bridge_Decks_3-4.djayMidiMapping`

The RC2 compiled bundle is intended for Apple Silicon, uses an ad-hoc signature, and is not notarized. The owner successfully launched the deployment-target-corrected build on macOS 26.7.3; this newly supplied archive has not been independently launched on another Mac. The project is not guaranteed for every Mac configuration; two X1s simultaneously remain unverified.

**Installation:** Download the current v2.1 menu-dialog-fix compiled ZIP instead; see [installation instructions](INSTALLATION.md). These older RC2 details are retained for historical context.

## Current source and older misplaced archive

**Historical developer source (no longer attached to v2.1-rc):** [`X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip`](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip) — SHA-256 `20cab607215088ab055354a46c995d8cfe0f681b5e250a3b7fbbd6ae15f9b9fb`, previously uploaded to v2.1 RC2, now superseded. Includes the macOS 13 deployment target and bundled executable validation.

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

## Historical release housekeeping

The current v2.1 menu-dialog-fix compiled and source ZIPs are both published under the existing `v2.1-rc` release and their digests match GitHub metadata. The older December 7 v2.1 source ZIP remains incorrectly attached to the separate v2.0 release; the original v2.0 binary should be preserved. The `v2.1-rc` release title and description may still need manual editing to reflect the latest files.

The `main` tree primarily contains documentation; current Rust/Swift source is distributed as a ZIP Release asset.
