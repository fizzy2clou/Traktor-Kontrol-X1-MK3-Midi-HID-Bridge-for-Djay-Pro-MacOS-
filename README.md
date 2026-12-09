# X1 × djay Bridge

A community-built macOS HID-to-MIDI bridge connecting the **Native Instruments Traktor Kontrol X1 MK3** with **Algoriddim djay Pro**.

> An independent, unofficial, non-commercial hobby project developed primarily for personal use and shared freely with the community. Not affiliated with, endorsed by, or supported by Native Instruments, Algoriddim, or Rane. All trademarks belong to their respective owners. Provided as-is, without warranty or guaranteed support.

## Release status (December 2026)

| Version | Status |
| --- | --- |
| **v2.1 RC2 — current community test build** | **Owner-tested with one X1 MK3** in 2-deck and 4-deck modes. Compiled Apple Silicon ZIP and source ZIP prepared; GitHub Release asset availability must be checked separately. **Two physical X1s together not yet hardware-tested.** |
| [v2.0 integrated](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0) | Previous public release, published December 3, 2026; verified on the development Apple Silicon Mac. |
| v1.2 | Historical tested build |
| [v1.1](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v1.1) | Older published prerelease |

**v2.0 is now public:** [v2.0 release](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0) includes a [binary ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Binary_With_Notices_REVIEW.zip) and a separate [source ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Source_With_Notices_REVIEW.zip). Publication does not establish an independent clean rebuild or second-Mac test. Do not download v1.1 expecting v2.0 features.

## v2.1 RC2 — macOS 26-compatible Apple Silicon app (community test, December 9, 2026)

**For most users:** Download the corrected compiled Apple Silicon application ZIP from [GitHub Releases](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases) **once the maintainer has uploaded it**. The prepared compiled asset is `X1_v2.1_RC2_Compiled_macOS26_Compatible_With_Notices_REVIEW.zip` (SHA-256 `f8770a984c1cd55f08b2b18ca2064c54838b81b99440c5d2303e47e4139197b0`). It contains `X1 djay Bridge v2.1 DEV.app`, the djay MIDI mapping, and collected third-party license notices; notice review remains incomplete. Extract, move the app to Applications, configure djay OSC (`127.0.0.1:10000`) and grant Accessibility permission. **No Rust/Swift/Cargo compilation is needed** for this binary ZIP.

**Compatibility fix:** The previous compiled release ZIP accidentally required macOS 27.2 and could be rejected by macOS 26. The corrected build was compiled and launched successfully on the maintainer’s macOS 26.7.3 Mac; its bundled executables declare macOS 13.0 as their minimum and are ARM64. These checks do not independently establish compatibility with every macOS release. Do not distribute the older incompatible compiled ZIP.

**Important:** This is an ad-hoc signed, non-notarized arm64 macOS build. The owner has verified one X1; using two physical X1s simultaneously is experimental and unverified. Read the [compiled app installation guide](docs/INSTALLATION.md) before use. The existing source ZIP documents the features but may still require the separate deployment-target build fix before generating a macOS 26-compatible app; avoid claiming the older source archive reproduces this corrected binary. GitHub release upload is a separate step; documentation does **not** publish the asset.

## v2.1 RC2 community source build (updated December 7, 2026)

The owner reports that the latest v2.1 RC2 build is **working with one physical X1 MK3** on Apple Silicon macOS. It supports a startup choice between **2 Decks** (original features and optional System One waveforms) and **4 Decks** (assign one or two X1s with Keep / Swap / Cancel). With one X1, Swap selects Decks 3/4 rather than 1/2. The four-deck mode includes independent MIDI/LED/OLED states, AX loop-size startup reading and **live AX BPM on Decks 1–4** with OSC fallback.

**New OLED time option:** The macOS menu-bar item **Show remaining track time** is enabled by default. Switch it off to show elapsed time; switch it back on for remaining time. The setting works live in both 2- and 4-deck modes and is remembered between app launches.

**Latest source ZIP to upload to GitHub Releases:** `X1_v2.1_RC2_AX_BPM_Time_Display_Menu_BUILD_FIX.zip` (SHA-256 `03abc5c807a52de5171531292d3883b999131f79b338190e2ffa8dae11fb3288`). This is a **source build kit**, not a prebuilt/notarized app. The earlier time-menu ZIP had a build-time patch-anchor failure; use the **BUILD_FIX** package instead.

**Hardware status:** One-X1 modes are owner-tested. Operating **two physical X1s simultaneously remains unverified** and is offered for community testing/debugging, not guaranteed live-performance use.

[RC2 community instructions, feature details and the updated asset checksum](docs/V21_RC2_COMMUNITY_RELEASE.md). **GitHub release asset status must be verified separately:** editing documentation does not upload this ZIP or replace an existing asset. The v2.0 public release remains available below.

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

**Source location:** The Git `main` tree contains documentation rather than the complete Rust/Swift project. The [published v2.0 Release](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0) separately hosts [X1_v2.0_Source_With_Notices_REVIEW.zip](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Source_With_Notices_REVIEW.zip). The archive exists and should be the first source inspected for future development; its internal completeness and reproducibility have **not** been independently verified in this documentation update. The v2.1 RC2 combined build is distributed as separate compiled and source ZIP release assets rather than as the full Rust/Swift source tree on `main`. Earlier design/prototype work remains in [draft PR #3](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/pull/3); that draft is not the current tested application. Check the [Releases page](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases) for actual downloadable v2.1 RC2 assets.

The headless receiver derives from [Kyle Awayan's djay-pro-bridge](https://github.com/kyleawayan/djay-pro-bridge/tree/poc/system-one-telemetry) (MIT license, copyright © 2026 Kyle Awayan). Preserve its copyright and MIT license notice in distributed copies. Original contributions owned by fizzy2clou are licensed under [MIT](LICENSE). The combined Rust bridge is distributed under GPL-3.0-or-later due to Encdr; third-party components retain their own terms. See [licensing details](docs/LICENSING.md). The project owner confirmed the application icons were created for this project using ChatGPT; this is not an independent trademark clearance.
