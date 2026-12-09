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

**Recommended for users:** [Download the updated compiled Apple Silicon macOS app](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_RC2_Compiled_Apple_Silicon_With_Notices_REVIEW.zip) — `X1_v2.1_RC2_Compiled_Apple_Silicon_With_Notices_REVIEW.zip`

- SHA-256: `828c0bc91bb017544b59a55f8c68a78a9bc6a1a9eabd459d7cfa39a598d87f5b` (**verified against the newly uploaded GitHub Release asset metadata on December 9, 2026**).
- Ready-to-run `X1 djay Bridge v2.1 DEV.app` and updated separate MIDI mappings for **Decks 1/2** and **Decks 3/4**; **no Rust, Cargo, Swift or source compilation required**.
- Apple Silicon ARM64. All bundled executables declare a minimum of macOS **13.0**; the owner confirmed successful launch on macOS **26.7.3** after fixing the earlier erroneous 27.2 deployment requirement. Ad-hoc signed, **not notarized**; third-party notice review remains incomplete.
- Each launch offers **2 Decks** (full original operation and optional System One waveforms) or **4 Decks** (one or two X1s and Keep / Swap / Cancel OLED deck assignment). With one X1, Swap selects 3/4. Four-deck live AX BPM covers Decks 1–4 with OSC fallback; direct AX loop initialization, time/progress, MIDI and LED/OLED feedback are retained.
- Menu option **Show remaining track time** switches remaining/elapsed clock displays live in both modes, with preference saved.
- **One-X1 setups are hardware-tested; two-X1 simultaneous operation is experimental and not physically verified.** Do not rely on experimental configurations during a live set.

**MIDI mapping setup:** Use the mapping matching the selected deck pair/virtual MIDI endpoint, particularly for Decks 3/4. Avoid reusing an old MK1 or 2-deck-only profile for four-deck operation. The precise mapping filenames in the newly uploaded compiled ZIP have not been independently verified.

See [compiled installation instructions](docs/INSTALLATION.md) and [community verification/release notes](docs/V21_RC2_COMMUNITY_RELEASE.md).

**For developers:** the newer [v2.1 RC2 time-menu source ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.1_RC2_AX_BPM_Time_Display_Menu_BUILD_FIX.zip) currently sits **under the v2.0 Release, not under v2.1**. It includes the time-display feature but predates the macOS 26 deployment-target correction: do **not** assume it reproduces the compiled macOS 26-compatible app. The fixed source archive `X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip` is **not attached to GitHub Releases** as of this check. The older [v2.1 release](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.1-rc) also retains the December 4 source ZIP without later AX BPM/time/deployment fixes. Those source assets should be reorganized by the maintainer; the compiled download above is current.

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

**Source location:** The Git `main` tree primarily contains documentation rather than the full Rust/Swift application project. The full v2.1 build kit is distributed via separate source archives; the December 7 source ZIP is currently attached to the v2.0 Release and the older December 4 source ZIP to the v2.1 RC2 Release, while the macOS 26 deployment-target-fixed source ZIP is not uploaded. The [earlier design draft PR #3](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/pull/3) is not the latest tested implementation. See [RC2 download and verification details](docs/V21_RC2_COMMUNITY_RELEASE.md).

The headless receiver derives from [Kyle Awayan's djay-pro-bridge](https://github.com/kyleawayan/djay-pro-bridge/tree/poc/system-one-telemetry) (MIT license, copyright © 2026 Kyle Awayan). Preserve its copyright and MIT license notice in distributed copies. Original contributions owned by fizzy2clou are licensed under [MIT](LICENSE). The combined Rust bridge is distributed under GPL-3.0-or-later due to Encdr; third-party components retain their own terms. See [licensing details](docs/LICENSING.md). The project owner confirmed the application icons were created for this project using ChatGPT; this is not an independent trademark clearance.
