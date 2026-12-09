# Installation and source downloads — v2.1 current / v2.0 historical

## v2.1 — current compiled app: menu-dialog fix + three MIDI mappings

**[Download compiled app](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_Compiled_Apple_Silicon_macOS26_Menu_Fix_With_Mappings_REVIEW.zip):** `X1_v2.1_Compiled_Apple_Silicon_macOS26_Menu_Fix_With_Mappings_REVIEW.zip`  
SHA-256: `9a59af68242454134a1e2c8f4a56ef37dea9d23a85f7d6fcf4009e579d3df81f`

**[Download source ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_Source_macOS26_Menu_Fix_With_Mappings.zip):** `X1_v2.1_Source_macOS26_Menu_Fix_With_Mappings.zip`  
SHA-256: `edff87d97cc0a0adc7fd9c9902f2e2b1ccb01f4b306e9e240a87ecb426e16df8`

**Both files are uploaded to the existing `v2.1-rc` GitHub prerelease, and their SHA-256 values have been verified against GitHub's asset records.** The GitHub tag may still say RC2 even though these are the updated v2.1 packages. See [release notes](V21_MENU_DIALOG_FIX_RELEASE.md).

**Compiled application — recommended:**

1. Extract the new compiled ZIP on an Apple Silicon Mac. Copy `X1 djay Bridge v2.1 DEV.app` into Applications. No compilation is required.
2. Launch it through Finder, allowing normal macOS Privacy & Security approval if necessary. The app is ad-hoc signed and not Apple-notarized; never disable Gatekeeper or SIP globally.
3. Connect the X1 MK3. In djay Pro 6, configure OSC output to **`127.0.0.1:10000`** and grant macOS Accessibility permission for the bridge/required helpers.
4. Import the correct included mapping according to the mode:
   - `X1 MK3 Bridge Two Banks.djayMidiMapping` — original two-deck profile.
   - `X1_MK3_Bridge_Decks_1-2.djayMidiMapping` — four-deck mode Decks 1/2.
   - `X1_MK3_Bridge_Decks_3-4.djayMidiMapping` — four-deck mode Decks 3/4.
5. Match each mapping with its corresponding virtual MIDI endpoint. On startup choose **2 Decks** or **4 Decks**; in four-deck mode, use **Keep/Swap** to assign the active pair.
6. Check that **Blink warning** and other menu settings now open foreground dialogs, and that **Show remaining track time** still toggles immediately.

The owner tested the new dialog fix. Use two-controller mode only for noncritical testing: simultaneous two-X1 operation is not yet hardware-verified. Optional 2-deck System One waveforms can unload djay tracks and alter audio routing; connect before loading music.

**Source build:** Developers can extract the source ZIP and run `bash BUILD_V21_DEV.command` from `X1_v2.0_Source_Candidate/X1_v2.0_Integrated_Headless_Kit`. Rust/Cargo, Swift and Apple build tools are required. The source archive was structurally checked but not compiled in this environment.

---

### Previous v2.1 RC2 instructions (historical, superseded)

## v2.1 RC2 — install the compiled app

**Historical note:** The previous RC2 compiled package was replaced and its checksum verified on GitHub. Use the new v2.1 menu-dialog-fix package above, which is now uploaded; RC2 instructions below remain only as a historical reference.

**Intended compiled ZIP:** `X1_v2.1_RC2_Compiled_macOS26_Compatible_With_Notices_REVIEW.zip`  
**SHA-256 of the provided ZIP:** `b2b93661cddcdbe5660ad975c685bfbe1618bfb08bef488cf9626a44b748826a` (previous RC2 asset; see GitHub Releases).

The intended ZIP was inspected and includes `X1 djay Bridge v2.1 DEV.app` plus all three mappings:

- **Original two-bank mapping:** `X1 MK3 Bridge Two Banks.djayMidiMapping`
- **Four-deck, Decks 1/2:** `X1_MK3_Bridge_Decks_1-2.djayMidiMapping`
- **Four-deck, Decks 3/4:** `X1_MK3_Bridge_Decks_3-4.djayMidiMapping`

For the previous RC2 compiled ZIP, installation was as follows:

1. Download the ZIP, confirm the SHA-256 checksum, and extract it on an Apple Silicon Mac. **There is no need to compile Rust or Swift.**
2. Move `X1 djay Bridge v2.1 DEV.app` to Applications. Launch via Finder and use the standard macOS Open / Privacy & Security process if prompted; the build is not Apple-notarized. Do not disable Gatekeeper or SIP globally.
3. Grant Accessibility permission as required, connect the X1 MK3 and configure djay Pro 6 OSC output to `127.0.0.1:10000`.
4. Choose **2 Decks** or **4 Decks** on startup. In four-deck mode, use Keep/Swap to select the 1/2 or 3/4 assignment; use the exact matching Decks 1/2 or Decks 3/4 mapping and virtual MIDI endpoint. The original two-bank mapping remains in the archive for legacy/two-deck use.
5. Open the menu-bar application controls as needed; **Show remaining track time** switches to elapsed time when disabled.

**Testing status:** The corrected build family was launched on macOS 26.7.3 with one X1. Two physical X1s simultaneously are still unverified. Connecting optional System One waveforms (2-deck mode only) may unload tracks or alter audio routing; connect before loading music.

**Display troubleshooting:** If controls work but some OLED displays remain white, first check whether upper meters move and whether the problem occurs in 2-deck mode, 4-deck mode or both. MIDI mapping alone cannot repair HID display initialization.

**Terminal note:** A prompt like `bash-3.2$` is normal. Recipients of the compiled app do not need Terminal to build it.

---

## Historical RC2 source build (superseded)

The previous RC2 source archive is [`X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip`](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.1-rc/X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip) (GitHub SHA-256 `20cab607215088ab055354a46c995d8cfe0f681b5e250a3b7fbbd6ae15f9b9fb`). It contains the macOS deployment-target correction, Rust/Swift sources and build tools. On Apple Silicon macOS, developers need the necessary Rust/Cargo, Swift and command-line tools. Internet access may be needed for dependencies.

For the **current v2.1 menu-dialog fix**, use the new source ZIP linked at the top of this page instead. The following command is preserved only for reproducing the older RC2 build:  The script may prompt for Return before starting compilation.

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

The older original v2.0 source ZIP is **not attached** to the currently published GitHub releases. For v2.1 development, the newer [RC2 source build](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.1_RC2_AX_BPM_Time_Display_Menu_BUILD_FIX.zip) can be inspected, but it predates the macOS 26 deployment-target fix. The corrected `X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip` source archive is attached to the v2.1 RC2 prerelease.

The [draft PR #3](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/pull/3) contains historical design work and is **not** the source of the latest compiled v2.1 RC2 app. See [architecture](V2_ARCHITECTURE.md) and [release checklist](V2_RELEASE_CHECKLIST.md).

## Logs and local data

- Bridge logs: `~/Library/Logs/X1-djay-Bridge/`
- Waveform cache / zoom: `~/Library/Caches/X1WaveformV14/`
- OSC UDP input: `127.0.0.1:10000` (only one listener)

Keep logs, caches, personal paths and captured telemetry private.
