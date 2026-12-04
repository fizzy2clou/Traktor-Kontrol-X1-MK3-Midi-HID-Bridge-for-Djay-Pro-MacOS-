# X1 × djay Bridge

A community-built macOS HID-to-MIDI bridge connecting the **Native Instruments Traktor Kontrol X1 MK3** with **Algoriddim djay Pro**.

> An independent, unofficial, non-commercial hobby project developed primarily for personal use and shared freely with the community. Not affiliated with, endorsed by, or supported by Native Instruments, Algoriddim, or Rane. All trademarks belong to their respective owners. Provided as-is, without warranty or guaranteed support.

## Release status (December 2026)

| Version | Status |
| --- | --- |
| **v2.0 integrated** | **Verified on the development Apple Silicon Mac** with the X1 MK3; **public v2.0 release published December 3, 2026** |
| v1.2 | Historical tested build |
| [v1.1](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v1.1) | Older published prerelease |

**v2.0 is now public:** [v2.0 release](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0) includes a [binary ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Binary_With_Notices_REVIEW.zip) and a separate [source ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Source_With_Notices_REVIEW.zip). Publication does not establish an independent clean rebuild or second-Mac test. Do not download v1.1 expecting v2.0 features.

## v2.1 RC2 community source candidate (December 4, 2026)

The project owner has verified **v2.1 RC2 with one physical X1 MK3** on Apple Silicon macOS, including 2-deck and 4-deck (1/2 or 3/4) modes, unified Keep/Swap assignment, MIDI/LED/OLED feedback, direct AX loop-size startup and time/progress. The new four-deck runtime **supports up to two X1 MK3 controllers**, but the simultaneous two-controller configuration **has not been hardware-tested**. Volunteers can help debug it.

[Read the v2.1 RC2 community release notes and testing instructions](docs/V21_RC2_COMMUNITY_RELEASE.md).

**Download status:** The v2.1 RC2 source ZIP has been prepared, but it **has not yet been uploaded as a GitHub Release asset**. Do not confuse draft [PR #3](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/pull/3) with a complete downloadable v2.1 release. The public v2.0 release remains available below.

## v2.0 features verified on the development setup

- One menu-bar application managing the Rust HID/MIDI bridge, OSC helper, live Accessibility BPM reader, and a **headless** System One waveform receiver (no full inspector window).
- **Center 128×64 OLED:** independent scrolling Deck 1/Deck 2 vertical waveforms, 16 chunky bars per deck, center playheads, djay logo when telemetry is absent.
- **Waveform zoom:** 2, 4, 8, or 16 seconds.
- **Outer FX OLEDs:** Neural Mix icons and live meters; loop, time, progress, LED, underglow, MIDI bank and hotcue functions retained.
- **Live BPM via macOS Accessibility:** independent BPM values with Sync off; both decks' values update with Sync on; OSC fallback.
- Manual **Connect Waveforms / Disconnect Waveforms** controls in the menu.

**Important:** Connecting the emulated System One endpoint **unloads djay decks and may change audio routing**. Connect **before loading tracks** and do not reconnect during a live set.

## Requirements

Apple Silicon macOS, an X1 MK3, djay Pro 6 for macOS, configured OSC output to `127.0.0.1:10000`, and macOS Accessibility permission for the live BPM helper. Other Macs and djay versions are not yet verified.

The verified local v2.0 app is **ad-hoc signed, not Apple Developer ID notarized**. The v2.0 binary was published and remains **ad-hoc signed, not Apple Developer ID notarized**. Independent installation and redistribution checks are documented in the release checklist.

## Setup and development

- [Installation and v2.0 distribution status](docs/INSTALLATION.md)
- [v2.0 architecture and source/editing guide](docs/V2_ARCHITECTURE.md)
- [Security, privacy, and license review](docs/PUBLISHING_SAFETY.md)
- [Public release checklist](docs/V2_RELEASE_CHECKLIST.md)
- [djay Pro 6 mapping and pre-trigger plans](docs/DJAY_PRO_6_MAPPING.md)
- Older [v1.2 user guide](docs/USER_GUIDE.md) and [release notes](docs/V1_2_RELEASE_NOTES.md) remain available as historical documentation.

## Source and licensing

**Source location:** The Git `main` tree contains documentation rather than the complete Rust/Swift project. The [published v2.0 Release](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0) separately hosts [X1_v2.0_Source_With_Notices_REVIEW.zip](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Source_With_Notices_REVIEW.zip). The archive exists and should be the first source inspected for future development; its internal completeness and reproducibility have **not** been independently verified in this documentation update. The new configurable 2-/4-deck work is a prototype in [draft PR #3](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/pull/3), not part of the published v2.0 app.

The headless receiver derives from [Kyle Awayan's djay-pro-bridge](https://github.com/kyleawayan/djay-pro-bridge/tree/poc/system-one-telemetry) (MIT license, copyright © 2026 Kyle Awayan). Preserve its copyright and MIT license notice in distributed copies. Original contributions owned by fizzy2clou are licensed under [MIT](LICENSE). The combined Rust bridge is distributed under GPL-3.0-or-later due to Encdr; third-party components retain their own terms. See [licensing details](docs/LICENSING.md). The project owner confirmed the application icons were created for this project using ChatGPT; this is not an independent trademark clearance.
