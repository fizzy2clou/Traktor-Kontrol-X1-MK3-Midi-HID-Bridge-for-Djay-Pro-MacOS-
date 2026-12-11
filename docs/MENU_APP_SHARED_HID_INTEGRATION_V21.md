# v2.1 menu-bar app integration: 2-deck legacy / 4-deck shared HID (2026-12-04)

The owner confirmed on a **single physical X1 MK3** that the standalone shared-HID binary handles either Decks 1/2 or Decks 3/4, automatically loads existing djay mappings, updates LEDs and live OLED telemetry, and initializes **actual** loop sizes via verified AXTitle controls in djay Pro's four-deck layout. Time and progress resumed after restarting djay Pro. Two physical devices together are **not yet hardware verified**.

## Isolated combined app candidate

New source package: `X1_v2.1_DEV_Integrated_Menu_Shared_HID_4Deck_Source.zip` (SHA-256 `6ff79fbae7ccd95a284e97e6ea529226341d856f1ac3c15f55bb455c1a64a4ca`).

The package uses the existing, hardware-tested build chain and app template, with a new exact-anchor postprocessor `patch_shared_hid_menu_v21.py` applied **after** the other v2.1 Swift patches.

**Startup contract:**
- At every launch, show **Start 2 Decks / 4 Decks (X1 Assignment) / Quit**, with no persisted default and no automatic layout detection.
- **2 Decks** launches the existing, unchanged `x1mk3-djay-bridge` binary, retains manually connectable System One waveforms, and keeps the original v2.0 OSC/AX paths and UI.
- **4 Decks** launches the new bundled `x1-dual-shared-bridge` using one Encdr HID owner.
  - One X1: Rust asks which pair (1/2 or 3/4), paints that pair's black-on-white FX digits plus the center logo and starts. (No Keep/Swap dialog for single X1; user chooses directly.)
  - Two X1s: Rust scans both, paints 1/2 on one and 3/4 on the other, **then** presents Keep / Swap / Cancel. Keep starts immediately; Swap reverses numbers, pauses one second, starts **without another confirmation**; Cancel aborts. Neither controller is released between preview and running.
  - Each X1 has its own MIDI OUT/IN ports, LED feedback state, deck OLED snapshots; one shared OSC reader handles four decks.
  - Four-deck OSC and synchronous direct AX startup metadata reader are bundled in `runtime/macos/fourdeck/`, selected with `X1_SHARED_OSC_SCRIPT`; the standalone Rust test still defaults to its previous `./macos/djay-osc.py` path.
  - No System One or waveform setup path is started in four-deck mode.
- Stop/Quit send SIGINT to the single active worker; fail closed on hardware disconnect.

**Build command:**
```bash
cd ~/Downloads && \
unzip -oq X1_v2.1_DEV_Integrated_Menu_Shared_HID_4Deck_Source.zip -d X1_v2.1_Integrated_Menu_Shared_HID && \
cd X1_v2.1_Integrated_Menu_Shared_HID/X1_v2.0_Source_Candidate/X1_v2.0_Integrated_Headless_Kit && \
bash BUILD_V21_DEV.command
```

The full build retains the existing pinned System One compilation only for two-deck mode. The built `.app` is placed in an isolated `~/Downloads/X1-v21-dev.XXXXXX/` folder; it does not replace installed builds.

**Quality gate:** Python menu patch chain applied successfully against source with all exact anchors; staged Swift content checked for absence of legacy preview and fake deck-pair field; Bash syntax, Python syntax, separate four-deck helper path, and ZIP CRC checks passed. No native macOS Rust/Swift compilation, full menu lifecycle run, or two-controller physical test has yet occurred for this combined candidate. Treat strictly as off-stage experimental, not a production release. Preserve owner-confirmed single-X1 v2.1 build unchanged.
