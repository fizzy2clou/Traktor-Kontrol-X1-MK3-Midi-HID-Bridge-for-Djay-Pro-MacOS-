# Installation and distribution status

## Current public release versus tested v2.0

The [GitHub v1.1 release](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v1.1) is still the latest published download. **The verified v2.0 integrated build is not yet published here**; do not use the v1.1 ZIP to install v2.0 features.

The developer has tested an Apple Silicon v2.0 app locally. To create an offline distribution, the separate `X1_v2.0_Portable_Release_Kit` must run `PACKAGE_VERIFIED_APP.command` **on the build Mac with the compiled verified .app present**. That packaging kit by itself does **not** contain the compiled app. Only publish the generated ZIP after completing [release checks](V2_RELEASE_CHECKLIST.md).

## When the v2.0 compiled release is available

1. Download the verified v2.0 compiled release ZIP from the project's GitHub Releases page (not yet posted).
2. Extract it, quit any competing bridge instances, then run `bash INSTALL_APP.command` from its extracted distribution directory.
3. The installer backs up an existing v2.0 app and installs `~/Applications/X1 djay Bridge v2.0.app`.
4. Open the app and start the bridge from the white X1 menu.
5. Enable djay Pro 6 OSC output to `127.0.0.1:10000`. Grant macOS Accessibility permission where required for live deck BPM. Restart after changing permissions.
6. Import/select the matching djay MIDI mapping. **The updated djay Pro 6 pre-trigger mapping is pending verification and has not yet been uploaded here.**
7. Choose **Connect Waveforms** before loading tracks. Check audio routing, then load tracks.

**Safety:** Creating the System One virtual MIDI endpoint may unload djay's loaded decks and change audio routing. Never connect or reconnect during a live set. Do not use the full System One Inspector simultaneously.

The app is ad-hoc signed and not notarized. Follow macOS's app-specific opening instructions only for files you trust; **do not disable Gatekeeper or SIP globally**.

## Logs and local data

- Bridge logs: `~/Library/Logs/X1-djay-Bridge/`
- Waveform cache / zoom: `~/Library/Caches/X1WaveformV14/`
- OSC UDP input: `127.0.0.1:10000` (one listener)

**Keep logs and cache private.** Diagnostic captures may include track metadata and filesystem paths.

For source rebuild instructions, see [architecture](V2_ARCHITECTURE.md). This repo currently lacks the complete Cargo project and is not yet a standalone source-build checkout.
