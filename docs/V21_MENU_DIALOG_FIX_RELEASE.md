# X1 × djay Bridge v2.1 — menu-dialog fix (December 9, 2026)

**Community test update · Apple Silicon macOS · not notarized**

This update resolves an issue reported by a community tester where menu-bar settings such as **Blink warning: 20 seconds…** could leave the app greyed out and apparently frozen. An Activity Monitor sample showed the Swift app in `BridgeApp.editThreshold()` → `NSAlert.runModal()`. The latest source build uses a foreground-aware alert handler so dialogs appear in front and return to menu-bar mode when dismissed. The owner has compiled and tested the fix successfully.

## Published release files (GitHub-verified)

**[Download compiled application](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_Compiled_Apple_Silicon_macOS26_Menu_Fix_With_Mappings_REVIEW.zip):** `X1_v2.1_Compiled_Apple_Silicon_macOS26_Menu_Fix_With_Mappings_REVIEW.zip`  
SHA-256: `9a59af68242454134a1e2c8f4a56ef37dea9d23a85f7d6fcf4009e579d3df81f`

**[Download source build kit](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_Source_macOS26_Menu_Fix_With_Mappings.zip):** `X1_v2.1_Source_macOS26_Menu_Fix_With_Mappings.zip`  
SHA-256: `edff87d97cc0a0adc7fd9c9902f2e2b1ccb01f4b306e9e240a87ecb426e16df8`

Both ZIPs are **attached to the existing [v2.1-rc GitHub prerelease](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.1-rc)**, and both SHA-256 checksums above match GitHub's uploaded-asset digests. The GitHub tag and release title may still say RC2; the ZIPs and app internal version are v2.1.

The compiled ZIP contains the **unchanged owner-tested signed application** (`X1 djay Bridge v2.1 DEV.app`), the two-bank MIDI mapping, two separate four-deck mappings, and collected notices. The source ZIP contains the updated menu-dialog and deployment-target build kit and both extra deck-pair mappings. The source kit has been structurally validated but has not been clean-compiled in this environment.

**This is still v2.1:** the app's internal name/version is `X1 djay Bridge v2.1 DEV` (2.1 / build 210). The ZIPs are labeled v2.1, not v2.1.1. Do not change or rename the signed app bundle.

## MIDI mappings included

- `X1 MK3 Bridge Two Banks.djayMidiMapping` — original two-bank/two-deck profile.
- `X1_MK3_Bridge_Decks_1-2.djayMidiMapping` — Decks 1/2 four-deck profile.
- `X1_MK3_Bridge_Decks_3-4.djayMidiMapping` — Decks 3/4 four-deck profile.

Import the relevant mapping into djay Pro 6 and select its corresponding bridge virtual MIDI endpoint. With one X1 in four-deck mode, Keep controls 1/2 and Swap selects 3/4.

## Other features preserved

- Startup choice between 2 Decks and 4 Decks; Keep / Swap / Cancel for four-deck assignment.
- Independent MIDI, LED and OLED feedback, loop-size startup initialization, and OSC telemetry.
- AX BPM reading for four decks, with OSC fallback.
- Menu setting to show **remaining or elapsed** track time, applied live and saved.
- Optional System One waveforms in two-deck mode only.

## Installation and compatibility

Extract the **compiled ZIP** and move `X1 djay Bridge v2.1 DEV.app` to Applications. No compilation tools are required. Configure djay Pro 6 OSC output to `127.0.0.1:10000`, authorize Accessibility access as needed, and import the appropriate MIDI mapping.

The 10 bundled Mach-O executables are Apple Silicon ARM64 and declare minimum macOS **13.0**. The earlier macOS 27.2 deployment-target mistake has been corrected. The application remains **ad-hoc signed, not Apple-notarized**, and should be opened using macOS standard security approval controls where necessary.

## Verification and warnings

- Owner confirmed that the menu freeze problem is resolved in the rebuilt app; independent retesting on the original reporter's Mac is still advisable.
- ZIP integrity passed for both distributions, and 19 signed resource manifest hashes matched the unmodified app resources. Full macOS `codesign --verify` and Gatekeeper assessment were not available in this environment.
- One-X1 operation has been tested. **Simultaneous operation with two physical X1s remains unverified.**
- Optional System One waveform connection can unload djay decks or change audio routing: connect before loading tracks and not during a performance.
- Collected third-party notices are provided for review; complete redistribution-license auditing is still outstanding.
- This is an unofficial, non-commercial project, not affiliated with Native Instruments or Algoriddim, and is provided as-is without warranty.

**Publication status:** Both current v2.1 ZIPs have been uploaded and checksum-verified. The GitHub `v2.1-rc` prerelease title and description may still need manual editing to describe the menu fix, both current ZIPs and their verified checksums. The old RC2 ZIPs have been replaced on this release. The earlier December 7 RC2 source ZIP remains misplaced on the separate v2.0 release.
