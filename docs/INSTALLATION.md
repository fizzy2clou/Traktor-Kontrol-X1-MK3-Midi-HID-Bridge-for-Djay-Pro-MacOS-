# Installation and source downloads — v2.0

## Published release (December 3, 2026)

The [v2.0 release](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0) is publicly available. Two files are attached:

| Release asset | What it is for |
| --- | --- |
| [X1_v2.0_Binary_With_Notices_REVIEW.zip](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Binary_With_Notices_REVIEW.zip) | Compiled v2.0 application for installation |
| [X1_v2.0_Source_With_Notices_REVIEW.zip](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Source_With_Notices_REVIEW.zip) | Source review archive; starting point for developer inspection and rebuild |

The **REVIEW** filenames and unresolved checks are retained. Publishing an archive does not mean it has been independently rebuilt on a fresh Mac or fully cleared for dependency-license distribution.

**Important distinction:** The repository's `main` Git tree currently contains documentation and licensing, not the full Rust/Swift v2.0 source tree. The source ZIP is available **separately under GitHub Releases**. That is why browsing `main` can make source code appear missing even though a downloadable source attachment exists.

## Install the published binary

1. Download the **binary ZIP** from the v2.0 release, not the source ZIP or the older v1.1 prerelease.
2. Extract it and inspect the included installation instructions. The release notes describe moving the app to Applications and importing the included djay MIDI mapping. **Exact archive member names and the presence of installer scripts have not been reverified in this documentation edit**, so follow the instructions in the downloaded ZIP rather than assuming an `INSTALL_APP.command` path exists.
3. Quit any other X1 bridge that owns the controller.
4. Configure djay Pro 6 OSC output to `127.0.0.1:10000` and grant macOS Accessibility permission for BPM. Restart relevant processes after permission changes.
5. Import the matching MIDI mapping from the package, if present, and select the bridge's MIDI endpoint in djay.
6. If using System One waveforms, **Connect Waveforms before loading tracks**, verify audio routing, then load tracks. Do not reconnect during a performance.

**System One warning:** Creating the virtual endpoint can unload tracks and change audio routing. Do not run the full System One Inspector simultaneously. This app is ad-hoc signed and not Apple notarized; do not disable Gatekeeper or SIP globally.

## Development and rebuilding

Use the [published v2.0 source ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Source_With_Notices_REVIEW.zip) as the next archive to **inspect** for the complete Rust/Swift source, Cargo project, build scripts, dependencies and notices. The existence of this ZIP is verified; this documentation update does **not** independently confirm every file inside it or prove a reproducible clean build.

The experimental startup-selected 2-/4-deck bridge lives in [draft PR #3](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/pull/3). It is **not** included in the published v2.0 binary. See [architecture](V2_ARCHITECTURE.md) and [release checklist](V2_RELEASE_CHECKLIST.md).

## Logs and local data

- Bridge logs: `~/Library/Logs/X1-djay-Bridge/`
- Waveform cache / zoom: `~/Library/Caches/X1WaveformV14/`
- OSC UDP input: `127.0.0.1:10000` (only one listener)

Keep logs, caches, personal paths and captured telemetry private.
