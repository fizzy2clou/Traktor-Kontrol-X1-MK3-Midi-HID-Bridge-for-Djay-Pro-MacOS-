# v2.1 RC2 — community test release (verified December 9, 2026)

**Release:** [v2.1 RC2 prerelease](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.1-rc). The owner verified operation with **one X1 MK3**, including 2-deck mode, either four-deck assignment, Keep/Swap, loop startup, and MIDI/LED/OLED state. **Simultaneous use of two physical X1 controllers remains untested.**

## Ready-to-run compiled app — uploaded and verified

**[Download the corrected macOS-compatible compiled ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_RC2_Compiled_macOS26_Compatible_With_Notices_REVIEW.zip)**

- **Filename:** `X1_v2.1_RC2_Compiled_macOS26_Compatible_With_Notices_REVIEW.zip`
- **SHA-256 (GitHub asset digest):** `f8770a984c1cd55f08b2b18ca2064c54838b81b99440c5d2303e47e4139197b0`
- Contains the compiled Apple Silicon `X1 djay Bridge v2.1 DEV.app`, a djay MIDI mapping, installation guidance and collected notices. **No Rust, Swift, Cargo or source compilation is required.**
- The prior compiled release ZIP required macOS **27.2** by mistake and could not launch on macOS 26. All bundled binaries in the replacement have minimum macOS **13.0**, and the owner confirmed launch on **macOS 26.7.3**. This does not guarantee every Mac configuration.
- The application is ad-hoc signed, **not Apple-notarized**. License/notice review remains incomplete.

See [installation instructions](INSTALLATION.md) for Finder installation, macOS security prompts, Accessibility authorization and djay OSC setup.

## Source packages — current placement and compatibility

GitHub currently has **two different RC2 source archives**:

- [Older December 4 RC2 source](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_RC2_Public_Source_With_Notices.zip), SHA-256 `230d22da72246a2c3f2998d94b5343486f2514f552deffeb8c92014d16f55ac8`, attached to **v2.1 RC2**. This predates the newer AX BPM/time menu changes.
- [December 7 RC2 AX BPM/time-menu source](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.1_RC2_AX_BPM_Time_Display_Menu_BUILD_FIX.zip), SHA-256 `03abc5c807a52de5171531292d3883b999131f79b338190e2ffa8dae11fb3288`, currently attached to the **v2.0 release** by mistake. This predates the macOS 26 deployment target correction.

**Neither currently uploaded source archive reproduces the corrected compiled macOS 26 build as-is.** The separately prepared `X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip` has **not been attached** to GitHub releases. If distributing source to enable reproducible builds, upload that fixed archive to the v2.1 RC2 prerelease and consider relocating the incorrectly placed older source assets. Do not describe the old v2.0 Release source download as original v2.0 source.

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

The corrected compiled asset is **already uploaded and checksum-verified**, and users can download it directly from the v2.1 RC2 prerelease. No further binary upload is needed for this build.

Remaining manual tasks:

1. **Edit the GitHub v2.1-rc Release description:** It currently describes an older source-only update and says the AX BPM changes were not compiled or tested. Update it to mention the ready-to-run macOS 26-compatible binary, owner-tested operation, and live remaining/elapsed time menu control.
2. **Clean up source release assets:** Move/remove the newer December 7 v2.1 source ZIP from the v2.0 Release, and upload the separate macOS 26 deployment-target-fixed source ZIP to the v2.1 RC2 Release if public source reproduction is intended.
3. Keep the original v2.0 compiled binary available for rollback. Keep the two-controller functionality labeled **hardware unverified**.

The repository `main` tree primarily contains docs and notices, not the complete integrated Rust/Swift project. The historic [draft PR #3](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/pull/3) is not the current RC2 application source.
