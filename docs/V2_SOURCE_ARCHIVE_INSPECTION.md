# Published v2.0 source ZIP: direct archive inspection (2026-12-04)

## Verified source inventory

The owner supplied the exact `X1_v2.0_Source_With_Notices_REVIEW.zip` attached to the published v2.0 release. It was opened successfully in the development environment (402 ZIP entries, 3,017,302 compressed bytes). Unlike previous release-metadata-only checks, **its member list and build scripts were directly inspected**.

The top-level `X1_v2.0_Source_Candidate/` contains:

- `x1mk3-djay-bridge/Cargo.toml`, `Cargo.lock`, `src/main.rs`, `macos/DjayAccessibility.swift`, and `vendor/encdr/`
- `X1_v2.0_Integrated_Headless_Kit/source/X1djayMenuBar.swift` and `source/X1BPMAXLive.swift`
- `X1_v2.0_Integrated_Headless_Kit/HeadlessWaveformMain.swift` and `X1WaveformExporter.swift`
- `X1_v2.0_Integrated_Headless_Kit/INSTALL_V20_REBUILD.command` plus Python source-reassembly patches and the app-template
- `X1_v2.0_Integrated_Headless_Kit/X1 MK3 Bridge Two Banks.djayMidiMapping`
- `LICENSES/`, `THIRD_PARTY_NOTICES/` and a dependency review CSV

**Correction:** complete base source and a rebuild kit are contained in the release ZIP. They are not tracked as an ordinary checked-out source tree in Git `main`. This resolves the previously alleged missing-file blocker.

## Actual build behavior

The archived script stages a temporary copy of the Cargo project, overlays the archived v2.0 source and patches, invokes Cargo and Swift, fetches the pinned System One upstream source at commit `f598ad28b8d1512131058e2ee6312728f853748d`, signs the resulting app and stages a candidate archive. It requires Apple Silicon macOS with build tools and network access. A clean native rebuild was **not run** in this environment.

## Startup gate integration started

An isolated v2.1 DEV source candidate was constructed from this exact owner-supplied release archive, modifying only the **development copy** of the rebuild kit:

- `patch_startup_mode_v21.py` applies **after** `patch_menu_headless.py`, using exact source anchors so unexpected source changes fail.
- The generated Swift menu shows a **2 Decks / 4 Decks (Preview) / Quit** modal before any helper is launched.
- **2 Decks** starts existing two-deck code; System One continues to require explicit user connection.
- **4 Decks Preview** disables/hides waveform menu controls, rejects System One launch, and deliberately does **not** start the two-deck Rust controller: 3/4 routing and display are not implemented.
- The build candidate uses the distinct `X1 djay Bridge v2.1 DEV.app` name and `com.x1djay.bridge.v21.dev` bundle identifier, staging rather than installing over the working v2.0.

Verified here: applying both Python patchers to the actual archived menu, Python syntax, Swift frontend **parse-only**, build-script shell syntax, and ZIP integrity. **Not verified:** macOS AppKit typechecking, complete native build, real controllers, djay mapping, accessibility permissions, or performance behavior.

## Required remaining integration

- Build the dev candidate on Apple Silicon; verify that the unchanged 2-deck flow remains fully functional.
- Implement stable physical HID selection, Decks 3/4 MIDI port + mapping and dedicated AX readers; only then enable 4-deck controller startup.
- Refactor the legacy two-app-oriented design docs to the agreed single supervisor; no duplicate System One helper or duplicate OSC listener.
- Keep the draft PR unmerged until tested. Do not replace the published v2.0 application.

This note is a development audit, not a claim that source-to-binary reproduction or third-party license clearance is complete.
