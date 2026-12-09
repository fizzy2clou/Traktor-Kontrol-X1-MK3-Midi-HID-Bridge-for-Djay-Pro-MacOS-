# X1 × djay Bridge

A community-built macOS HID-to-MIDI bridge connecting the **Native Instruments Traktor Kontrol X1 MK3** with **Algoriddim djay Pro**.

> An independent, unofficial, non-commercial hobby project developed primarily for personal use and shared freely with the community. Not affiliated with, endorsed by, or supported by Native Instruments, Algoriddim, or Rane. All trademarks belong to their respective owners. Provided as-is, without warranty or guaranteed support.

## Release status (verified December 9, 2026)

| Version | Status |
| --- | --- |
| **[v2.1 — menu-dialog fix](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.1-rc)** | **Current uploaded community prerelease** (existing GitHub tag `v2.1-rc`); owner-tested fix for invisible modal dialogs; one-X1 operation tested. |
| [v2.0](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0) | Previous public binary release; available for rollback. |

## Download v2.1 — menu-dialog fix + three MIDI mappings

**[Download compiled Apple Silicon app](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_Compiled_Apple_Silicon_macOS26_Menu_Fix_With_Mappings_REVIEW.zip)** — `X1_v2.1_Compiled_Apple_Silicon_macOS26_Menu_Fix_With_Mappings_REVIEW.zip`  
SHA-256: `9a59af68242454134a1e2c8f4a56ef37dea9d23a85f7d6fcf4009e579d3df81f` (**verified against the uploaded GitHub Release asset**).

**[Download updated source build kit](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_Source_macOS26_Menu_Fix_With_Mappings.zip)** — `X1_v2.1_Source_macOS26_Menu_Fix_With_Mappings.zip`  
SHA-256: `edff87d97cc0a0adc7fd9c9902f2e2b1ccb01f4b306e9e240a87ecb426e16df8` (**verified against the uploaded GitHub Release asset**).

Both ZIPs are now **published on the [v2.1 community prerelease page](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.1-rc)**. The existing GitHub tag is still `v2.1-rc` and the release title may still say RC2; these are GitHub release metadata, not names of the new ZIP files.

The compiled ZIP contains `X1 djay Bridge v2.1 DEV.app` (internal version 2.1 / build 210) plus:

- `X1 MK3 Bridge Two Banks.djayMidiMapping` — original two-deck mapping.
- `X1_MK3_Bridge_Decks_1-2.djayMidiMapping` — four-deck 1/2 mapping.
- `X1_MK3_Bridge_Decks_3-4.djayMidiMapping` — four-deck 3/4 mapping.

**Fix:** Menu-bar settings dialogs such as **Blink warning: 20 seconds…** are explicitly foregrounded instead of remaining hidden while the app looks greyed out. The owner has successfully tested the fix. Other capabilities retained: 2-/4-deck startup selection, Keep/Swap assignments, HID/MIDI/LED/OLED feedback, OSC telemetry, AX BPM for Decks 1–4, loop-size initialization, remaining/elapsed time toggle and optional two-deck System One waveforms.

**Requirements:** Apple Silicon macOS and djay Pro 6; configure OSC output to `127.0.0.1:10000` and grant required Accessibility permission. The compiled build is ad-hoc signed, **not Apple-notarized**, and its executables declare minimum macOS 13.0. **Two simultaneous physical X1s remain unverified**, and third-party license notice review remains incomplete.

See [updated v2.1 release notes](docs/V21_MENU_DIALOG_FIX_RELEASE.md) and [installation instructions](docs/INSTALLATION.md).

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

- [Install the current compiled v2.1 app or build from source](docs/INSTALLATION.md)
- [v2.0 architecture and source/editing guide](docs/V2_ARCHITECTURE.md)
- [Security, privacy, and license review](docs/PUBLISHING_SAFETY.md)
- [Public release checklist](docs/V2_RELEASE_CHECKLIST.md)
- [djay Pro 6 mapping and pre-trigger plans](docs/DJAY_PRO_6_MAPPING.md)
- Older [v1.2 user guide](docs/USER_GUIDE.md) and [release notes](docs/V1_2_RELEASE_NOTES.md) remain available as historical documentation.

## Source and licensing

**Source location:** The Git `main` tree primarily holds documentation. The current [v2.1 source build ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_Source_macOS26_Menu_Fix_With_Mappings.zip) is published as an asset of the `v2.1-rc` community prerelease. Earlier draft PR #3 is not the latest integrated source. The older December 7 v2.1 source archive remains incorrectly attached to the v2.0 Release and should not be used for current macOS 26 rebuilds.

The headless receiver derives from [Kyle Awayan's djay-pro-bridge](https://github.com/kyleawayan/djay-pro-bridge/tree/poc/system-one-telemetry) (MIT license, copyright © 2026 Kyle Awayan). Preserve its copyright and MIT license notice in distributed copies. Original contributions owned by fizzy2clou are licensed under [MIT](LICENSE). The combined Rust bridge is distributed under GPL-3.0-or-later due to Encdr; third-party components retain their own terms. See [licensing details](docs/LICENSING.md). The project owner confirmed the application icons were created for this project using ChatGPT; this is not an independent trademark clearance.
