# v2.0 architecture and future edits

The tested v2.0 application has **one visible menu-bar app**, but several bundled helper processes. There is no System One Inspector window.

```text
djay Pro 6
  ├─ OSC (UDP 10000) ─> djay-osc.py ──> time, loop, progress, meters
  ├─ macOS AX ────────> x1-bpm-ax-live ─> live BPM per deck
  │                  └─> startup metadata reader
  └─ System One/CoreMIDI ─> SystemOneHeadless ─> local waveform cache
X1djayMenuBar ─> starts/stops components; Connect/Disconnect Waveforms
Rust x1mk3-djay-bridge ─> X1 MK3 HID, MIDI ports, LEDs and OLED rendering
```

## Behavior and boundaries

- The center 128×64 OLED displays two independent vertical waveforms with **16 thick bars per deck**, center playheads, no beat markers and selectable **2/4/8/16 second zoom**.
- The outer FX screens continue showing Neural Mix icons and animated audio meters.
- AX reads the *displayed* BPM for each djay deck. OSC is a fallback; never force independent decks to show equal BPM when Sync is disabled.
- Connecting the emulated System One endpoint can **unload tracks and change audio routing**. The connection is explicitly user-controlled; do not add silent reconnection during playback.
- The receiver writes local telemetry cache; it should not transmit track metadata to external services.

## Editing source

**Availability correction (December 4, 2026):** A [v2.0 source ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Source_With_Notices_REVIEW.zip) is published as a release attachment, separately from the Git `main` tree. Its contents have not yet been independently inventoried here, so verify the complete Rust/Swift tree, dependencies and clean rebuild before integrating the [2-/4-deck prototype](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/pull/3). Do not confuse “not checked into `main`” with “not downloadable.”


The verified local rebuild kit is `X1_v2.0_Integrated_Headless_Kit`, specifically its **packaging-fixed** version, embedded as `SOURCE/X1_v2.0_Rebuild_Source.zip` in the separate portable release kit. It uses the original Rust project at `~/Downloads/x1mk3-djay-bridge` by default, including `Cargo.toml` and `vendor/encdr`. `X1_SOURCE_PROJECT` can point to another checkout.

| Feature | Rebuild kit file(s) |
| --- | --- |
| Controller and OLED loop | `source/main.rs`, `patches/patch_rust_v147.py` |
| FX Neural Mix / meters | `source/fx_display.rs`, `patches/slim_fx.py`, `patches/meter_rows.py`, `patches/tall_meter.py` |
| Center display | `patches/center_vertical_waveform.rs` |
| OSC state / AX integration | `source/djay-osc.py`, `patches/ax_bpm.py`, `patches/progress.py`, `patches/osc_startup.py` |
| AX live BPM | `source/X1BPMAXLive.swift` |
| Startup AX | `source/DjayStartupMetadataOnce.swift` |
| Headless waveforms | `HeadlessWaveformMain.swift`, `X1WaveformExporter.swift` |
| Menu | `source/X1djayMenuBar.swift`, `patch_menu_headless.py` |
| Bundle/build | `app-template/`, `INSTALL_V20_REBUILD.command` |
| Zoom | `ZOOM_IN.command`, `ZOOM_OUT.command`, `RESET_ZOOM.command` |

**Edit source/patches, not the compiled app.** The installer stages fresh Rust sources and applies patches, so edits to only the separate Cargo checkout's `src/main.rs` may be overwritten.

The System One decoder is adapted from [kyleawayan/djay-pro-bridge](https://github.com/kyleawayan/djay-pro-bridge/tree/poc/system-one-telemetry), pinned at `f598ad28b8d1512131058e2ee6312728f853748d`. Retain MIT attribution and notices. Use a separate `v2.1` application name and bundle identifier for changes; preserve the verified v2.0.

## Minimum regression tests

Rust check and unit tests; Swift release build; launch/quit; reconnect prevention; center waveforms (both decks independently, no stale cache); zoom; two FX meters and Neural Mix icons; AX BPM with Sync on/off; elapsed/progress/loops; LEDs and hotcue banks; MIDI pre-trigger mapping after it is supplied; second Apple Silicon Mac distribution installation.

The local application was confirmed working by the developer, but the public installer and second-Mac experience are **not yet independently verified**.
