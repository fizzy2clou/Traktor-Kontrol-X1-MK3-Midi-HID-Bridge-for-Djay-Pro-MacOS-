# X1 × djay Bridge

A community-built macOS HID-to-MIDI bridge connecting the **Native Instruments Traktor Kontrol X1 MK3** with **Algoriddim djay Pro**.

> An independent, unofficial, non-commercial hobby project developed primarily for personal use and shared freely with the community. Not affiliated with, endorsed by, or supported by Native Instruments, Algoriddim, or Rane. All trademarks belong to their respective owners. Provided as-is, without warranty or guaranteed support.

## Release status (verified December 9, 2026)

| Version | Status |
| --- | --- |
| **[v2.1 RC2](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.1-rc)** | **Current community prerelease.** Compiled Apple Silicon app is uploaded and verified by GitHub's asset SHA-256; tested with one X1 MK3. Two physical X1s simultaneously remain hardware-unverified. |
| **[v2.0](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0)** | Previous stable public release (December 3, 2026). Its compiled binary remains available. |
| v1.2 | Historical tested build |
| [v1.1](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v1.1) | Older published prerelease |

## Download v2.1 RC2

**Compiled app replacement in progress:** The maintainer has identified that the most recently uploaded compiled ZIP is the **wrong package**. Do not use the currently listed compiled asset as the definitive RC2 distribution until it is replaced.

**Intended replacement file:** `X1_v2.1_RC2_Compiled_macOS26_Compatible_With_Notices_REVIEW.zip` — SHA-256 `b2b93661cddcdbe5660ad975c685bfbe1618bfb08bef488cf9626a44b748826a` (verified against the locally supplied ZIP; **not yet verified as a GitHub Release asset**).

The intended ZIP includes `X1 djay Bridge v2.1 DEV.app` and these confirmed mapping files:
- `X1 MK3 Bridge Two Banks.djayMidiMapping`
- `X1_MK3_Bridge_Decks_1-2.djayMidiMapping`
- `X1_MK3_Bridge_Decks_3-4.djayMidiMapping`

Once uploaded, get it from the [v2.1 RC2 release page](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.1-rc) and confirm the downloaded checksum matches the value above. It is a compiled Apple Silicon app, not a source build. The user-tested macOS 26 deployment-target fix remains part of this RC2 release family; the newly supplied ZIP has not yet been independently launched on another Mac.

The bridge offers 2 Decks and 4 Decks at startup. In 4-deck mode, Keep/Swap assigns one X1 to 1/2 or 3/4; two-device operation remains physically unverified. Other features include independent MIDI/OLED/LED feedback, live AX BPM for decks 1–4, loop initialization, and the live remaining/elapsed track-time menu toggle. Optional System One waveforms are limited to 2-deck mode.

See [installation and mapping instructions](docs/INSTALLATION.md) and [RC2 community release details](docs/V21_RC2_COMMUNITY_RELEASE.md).

**For developers:** [Download the current macOS 26 deployment-target-fixed source ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip), SHA-256 `20cab607215088ab055354a46c995d8cfe0f681b5e250a3b7fbbd6ae15f9b9fb`. The older December 7 time-menu source ZIP is still attached to the v2.0 Release by mistake and should not be used for macOS 26 rebuilds.
The [v2.0 compiled binary](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Binary_With_Notices_REVIEW.zip) remains available. GitHub's v2.0 Release no longer contains the earlier `X1_v2.0_Source_With_Notices_REVIEW.zip` attachment, so older direct references to that file are obsolete.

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

- [Install compiled v2.1 RC2 app or build from source; v2.0 downloads](docs/INSTALLATION.md)
- [v2.0 architecture and source/editing guide](docs/V2_ARCHITECTURE.md)
- [Security, privacy, and license review](docs/PUBLISHING_SAFETY.md)
- [Public release checklist](docs/V2_RELEASE_CHECKLIST.md)
- [djay Pro 6 mapping and pre-trigger plans](docs/DJAY_PRO_6_MAPPING.md)
- Older [v1.2 user guide](docs/USER_GUIDE.md) and [release notes](docs/V1_2_RELEASE_NOTES.md) remain available as historical documentation.

## Source and licensing

**Source location:** The Git `main` tree primarily contains documentation; the current v2.1 RC2 Rust/Swift source build kit is the [macOS 26 fixed source ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip) attached to the v2.1 prerelease. The older December 7 v2.1 source ZIP remains incorrectly attached to v2.0. [Draft PR #3](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/pull/3) contains older prototype work, not the current build.

The headless receiver derives from [Kyle Awayan's djay-pro-bridge](https://github.com/kyleawayan/djay-pro-bridge/tree/poc/system-one-telemetry) (MIT license, copyright © 2026 Kyle Awayan). Preserve its copyright and MIT license notice in distributed copies. Original contributions owned by fizzy2clou are licensed under [MIT](LICENSE). The combined Rust bridge is distributed under GPL-3.0-or-later due to Encdr; third-party components retain their own terms. See [licensing details](docs/LICENSING.md). The project owner confirmed the application icons were created for this project using ChatGPT; this is not an independent trademark clearance.
