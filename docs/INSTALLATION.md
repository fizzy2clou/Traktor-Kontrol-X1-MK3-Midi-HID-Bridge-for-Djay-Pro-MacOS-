# Installation and source downloads — v2.1 RC2 / v2.0

## v2.1 RC2 — install the compiled application (recommended for regular users)

The updated Apple Silicon download (including additional four-deck MIDI mappings) is **`X1_v2.1_RC2_Compiled_Apple_Silicon_With_Notices_REVIEW.zip`** (SHA-256: `828c0bc91bb017544b59a55f8c68a78a9bc6a1a9eabd459d7cfa39a598d87f5b`). **Confirmed uploaded to the [v2.1 RC2 release](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.1-rc):** [download the compiled ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_RC2_Compiled_Apple_Silicon_With_Notices_REVIEW.zip). Its published GitHub SHA-256 digest matches the checksum shown here. This is a **compiled application**, not an installer or source archive. **You do not need Terminal, Rust, Cargo, Swift, or Xcode to compile it.**

**macOS compatibility:** The previous compiled RC2 ZIP required macOS 27.2 by mistake. The replacement ZIP contains ARM64 executables declaring a **minimum macOS version of 13.0** and was launched successfully on **macOS 26.7.3**. This does not guarantee operation on every system. **Do not use the previous incompatible compiled ZIP.**

1. Download and extract the ZIP on an **Apple Silicon (arm64) Mac**.
2. Move **`X1 djay Bridge v2.1 DEV.app`** into **Applications**; it is a menu-bar app, so it may not open a standard window.
3. Launch it through Finder. The app is **ad-hoc signed, not Apple-notarized**, so macOS may require the normal **right-click → Open** or **System Settings → Privacy & Security** approval. Do not turn off Gatekeeper or SIP globally.
4. Allow the app and any relevant helpers to use **Accessibility** as macOS requires. Start djay Pro 6 and configure OSC output to **`127.0.0.1:10000`**.
5. Connect the X1 MK3. Choose **2 Decks** or **4 Decks** when the menu-bar app starts. In 4-deck mode, the controller shows its default numbers before **Keep / Swap / Cancel**. With one X1, Swap chooses Decks 3/4; with two X1s, it exchanges 1/2 with 3/4.
6. Import the **included deck-pair MIDI mappings** for the modes you want to use. For four-deck mode, configure the mapping for **Decks 1/2** on the bridge's 1/2 virtual MIDI endpoint and the mapping for **Decks 3/4** on its 3/4 virtual MIDI endpoint. With one X1, use the deck-pair mapping matching the Keep/Swap assignment. The actual mapping filenames inside this newly uploaded ZIP could not be independently inspected, so identify them by their 1/2 and 3/4 roles rather than assuming older file names. Do **not** substitute an MK1 or legacy two-deck-only profile.
7. The **Show remaining track time** menu option toggles remaining versus elapsed time on the OLED displays and is saved across launches.

**Requirements and warnings:** Designed for Apple Silicon macOS and djay Pro 6. One X1 is owner-verified; **two physical X1s simultaneously are not hardware-verified**. In 2-deck mode only, optional System One waveform connection can unload djay decks or change audio routing; connect before loading music, never during a performance. The compiled ZIP carries collected license notices with an explicitly incomplete review; this is not a claim of full redistribution clearance. The **source ZIP** remains a separate release asset for rebuilding and auditing.

**Troubleshooting:** If buttons work but OLED displays are white or show no track feedback, verify that the selected bridge deck mode, OSC output to `127.0.0.1:10000`, corresponding virtual MIDI endpoint, and deck-pair mapping are consistent. MIDI mapping affects controls/feedback but cannot alone repair an HID OLED initialization failure. Confirm whether the upper meters are updating before treating it as a display hardware issue.

**Common confusion:** If Terminal displays only `bash-3.2# Installation and source downloads — v2.1 RC2 / v2.0

## v2.1 RC2 — install the compiled application (recommended for regular users)

The corrected Apple Silicon download is **`X1_v2.1_RC2_Compiled_Apple_Silicon_With_Notices_REVIEW.zip`** (SHA-256: `828c0bc91bb017544b59a55f8c68a78a9bc6a1a9eabd459d7cfa39a598d87f5b`). Get it from the repository's [GitHub Releases](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases) **after the maintainer uploads the release asset**. This is a **compiled application**, not an installer or source archive. **You do not need Terminal, Rust, Cargo, Swift, or Xcode to compile it.**

**macOS compatibility:** The previous compiled RC2 ZIP required macOS 27.2 by mistake. The replacement ZIP contains ARM64 executables declaring a **minimum macOS version of 13.0** and was launched successfully on **macOS 26.7.3**. This does not guarantee operation on every system. **Do not use the previous incompatible compiled ZIP.**

1. Download and extract the ZIP on an **Apple Silicon (arm64) Mac**.
2. Move **`X1 djay Bridge v2.1 DEV.app`** into **Applications**; it is a menu-bar app, so it may not open a standard window.
3. Launch it through Finder. The app is **ad-hoc signed, not Apple-notarized**, so macOS may require the normal **right-click → Open** or **System Settings → Privacy & Security** approval. Do not turn off Gatekeeper or SIP globally.
4. Allow the app and any relevant helpers to use **Accessibility** as macOS requires. Start djay Pro 6 and configure OSC output to **`127.0.0.1:10000`**.
5. Connect the X1 MK3. Choose **2 Decks** or **4 Decks** when the menu-bar app starts. In 4-deck mode, the controller shows its default numbers before **Keep / Swap / Cancel**. With one X1, Swap chooses Decks 3/4; with two X1s, it exchanges 1/2 with 3/4.
6. Import the included **`X1 MK3 Bridge Two Banks.djayMidiMapping`** if djay does not automatically load the correct mapping, and select the corresponding virtual MIDI output/input.
7. The **Show remaining track time** menu option toggles remaining versus elapsed time on the OLED displays and is saved across launches.

**Requirements and warnings:** Designed for Apple Silicon macOS and djay Pro 6. One X1 is owner-verified; **two physical X1s simultaneously are not hardware-verified**. In 2-deck mode only, optional System One waveform connection can unload djay decks or change audio routing; connect before loading music, never during a performance. The compiled ZIP carries collected license notices with an explicitly incomplete review; this is not a claim of full redistribution clearance. The **source ZIP** remains a separate release asset for rebuilding and auditing.

, nothing is installing; that is just a shell prompt. Recipients of the compiled ZIP need not open Terminal at all.

---

## v2.1 RC2 — build from current source (developers)

The current source archive is [`X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip`](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip) (GitHub SHA-256 `20cab607215088ab055354a46c995d8cfe0f681b5e250a3b7fbbd6ae15f9b9fb`). It contains the macOS deployment-target correction, Rust/Swift sources and build tools. On Apple Silicon macOS, developers need the necessary Rust/Cargo, Swift and command-line tools. Internet access may be needed for dependencies.

Download that source ZIP into `~/Downloads`, then paste this **single** Terminal command block. The script may prompt for Return before starting compilation.

```bash
cd ~/Downloads && \
unzip -oq X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip -d X1_v2.1_RC2_Source_Build_Current && \
cd X1_v2.1_RC2_Source_Build_Current/X1_v2.0_Source_Candidate/X1_v2.0_Integrated_Headless_Kit && \
bash BUILD_V21_DEV.command
```

The earlier [December 7 RC2 source ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.1_RC2_AX_BPM_Time_Display_Menu_BUILD_FIX.zip) is attached to the **v2.0 release** in error and predates the deployment-target fix. Do not use it to produce a macOS 26-compatible app. A shell prompt such as `bash-3.2$` by itself is not a build error.

---

## Previous release: v2.0 (December 3, 2026)

The [v2.0 release](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0) is publicly available. The actual assets currently attached are:

| Release asset | What it is for |
| --- | --- |
| [X1_v2.0_Binary_With_Notices_REVIEW.zip](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Binary_With_Notices_REVIEW.zip) | Compiled v2.0 application for installation |
| [X1_v2.1_RC2_AX_BPM_Time_Display_Menu_BUILD_FIX.zip](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.1_RC2_AX_BPM_Time_Display_Menu_BUILD_FIX.zip) | **v2.1 RC2 source build** (attached to v2.0 Release in error); not the corrected macOS 26 deployment-target source |

The earlier v2.0 source archive is **not currently an attached asset**. Do not infer the v2.1 source ZIP under the v2.0 release is v2.0 source. The **REVIEW** filenames and unresolved checks are retained. Publishing an archive does not mean it has been independently rebuilt on a fresh Mac or fully cleared for dependency-license distribution.

**Important distinction:** The repository's `main` Git tree currently contains documentation and licensing, not the full Rust/Swift v2.0 source tree. The full source archives are distributed **separately as Release assets**, but the current filenames and release placement are mixed. That is why browsing `main` can make source code appear missing even though a downloadable source attachment exists.

## Install the published binary

1. Download the **binary ZIP** from the v2.0 release, not the source ZIP or the older v1.1 prerelease.
2. Extract it and inspect the included installation instructions. The release notes describe moving the app to Applications and importing the included djay MIDI mapping. **Exact archive member names and the presence of installer scripts have not been reverified in this documentation edit**, so follow the instructions in the downloaded ZIP rather than assuming an `INSTALL_APP.command` path exists.
3. Quit any other X1 bridge that owns the controller.
4. Configure djay Pro 6 OSC output to `127.0.0.1:10000` and grant macOS Accessibility permission for BPM. Restart relevant processes after permission changes.
5. Import the matching MIDI mapping from the package, if present, and select the bridge's MIDI endpoint in djay.
6. If using System One waveforms, **Connect Waveforms before loading tracks**, verify audio routing, then load tracks. Do not reconnect during a performance.

**System One warning:** Creating the virtual endpoint can unload tracks and change audio routing. Do not run the full System One Inspector simultaneously. This app is ad-hoc signed and not Apple notarized; do not disable Gatekeeper or SIP globally.

## Development and rebuilding

The older original v2.0 source ZIP is **not attached** to the currently published GitHub releases. For v2.1 development, the newer [RC2 source build](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.1_RC2_AX_BPM_Time_Display_Menu_BUILD_FIX.zip) can be inspected, but it predates the macOS 26 deployment-target fix. To reproduce the current compiled application on macOS 26, the maintainer should upload the separate `X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip` source archive.

The [draft PR #3](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/pull/3) contains historical design work and is **not** the source of the latest compiled v2.1 RC2 app. See [architecture](V2_ARCHITECTURE.md) and [release checklist](V2_RELEASE_CHECKLIST.md).

## Logs and local data

- Bridge logs: `~/Library/Logs/X1-djay-Bridge/`
- Waveform cache / zoom: `~/Library/Caches/X1WaveformV14/`
- OSC UDP input: `127.0.0.1:10000` (only one listener)

Keep logs, caches, personal paths and captured telemetry private.
