# X1 × djay Bridge

A community-built macOS HID-to-MIDI bridge connecting the **Native Instruments Traktor Kontrol X1 MK3** with **Algoriddim djay Pro**.

> An independent, unofficial, non-commercial hobby project developed primarily for personal use and shared freely with the community. Not affiliated with, endorsed by, or supported by Native Instruments, Algoriddim, or Rane. All trademarks belong to their respective owners. Provided as-is, without warranty or guaranteed support.

## Release status (December 9, 2026)

| Version | Status |
| --- | --- |
| **v2.1 — menu-dialog fix** | **New app and source ZIPs prepared for maintainer upload.** Owner-tested fixed Swift menu dialogs; original HID/MIDI/OSC behavior preserved. |
| **[v2.1 RC2](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.1-rc)** | Previous public community prerelease; currently hosts the earlier compiled and source packages. |
| **[v2.0](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0)** | Earlier public release. |

## v2.1 menu-dialog fix — prepared downloads

The owner rebuilt and successfully tested the fix for menu-bar settings dialogs that appeared to freeze the app. The Activity Monitor sample identified the `Blink warning` menu action waiting in `NSAlert.runModal()`. The updated Swift menu handler activates dialogs in the foreground and restores accessory mode afterward. The direct **Show remaining track time** toggle remains unchanged.

**Compiled ZIP to upload:** `X1_v2.1_Compiled_Apple_Silicon_macOS26_Menu_Fix_With_Mappings_REVIEW.zip`  
**SHA-256:** `9a59af68242454134a1e2c8f4a56ef37dea9d23a85f7d6fcf4009e579d3df81f`

**Source ZIP to upload:** `X1_v2.1_Source_macOS26_Menu_Fix_With_Mappings.zip`  
**SHA-256:** `edff87d97cc0a0adc7fd9c9902f2e2b1ccb01f4b306e9e240a87ecb426e16df8`

Both packages are **prepared locally but not yet verified as GitHub Release assets**. Use the [Releases page](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases) to check which files are actually uploaded; do not confuse them with the earlier RC2 archives.

The compiled package contains the app (`X1 djay Bridge v2.1 DEV.app`, internal version 2.1), the original **X1 MK3 Bridge Two Banks** mapping, and separate **Decks 1/2** and **Decks 3/4** mappings. No Rust/Swift tools are required to run the compiled ZIP. The executable bundle was copied unchanged from the owner's working build; all 10 Mach-O binaries are ARM64 with minimum macOS 13.0. It is ad-hoc signed, **not notarized**.

**Features:** 2-/4-deck launch choice, four-deck Keep/Swap deck-pair assignment, independent LEDs/OLEDs and virtual CoreMIDI pairs, AX loop-size and four-deck BPM data, live remaining/elapsed time toggle, plus optional two-deck System One waveforms. Two physical X1s running simultaneously remain **hardware-unverified**.

See [v2.1 release notes](docs/V21_MENU_DIALOG_FIX_RELEASE.md), [installation instructions](docs/INSTALLATION.md) and [older RC2 reference](docs/V21_RC2_COMMUNITY_RELEASE.md).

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
