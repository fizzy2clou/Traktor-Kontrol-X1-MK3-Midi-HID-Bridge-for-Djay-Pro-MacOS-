# Two-deck AX initialization regression in combined v2.1 app — 2026-12-04

**Hardware report:** Four-deck mode of the integrated menu-bar candidate works as expected. With djay in two-deck layout, the two-deck mode's loop size is not initialized correctly. Four-deck mode also seems to start faster.

**Source root cause:** `BUILD_V21_DEV.command` still compiled the original two-deck `source/DjayStartupMetadataOnce.swift`, with async `discover()` and a bounded 4000-element UI walk, while the four-deck branch compiled the subsequently proven synchronous direct `Decks`-group AX reader. This can leave the two-deck startup payload missing loop beats and cause fallback to 4.

**Candidate:** `X1_v2.1_DEV_Integrated_Menu_Two_Deck_AX_Startup_Fix.zip` SHA-256 `eb61aac1494c6356546c712abf3d1247e5cc5b33cf1bcaa0d6f1c511895827ef`.

- Adds `source/DjayStartupMetadataOnceTwoDeckDirect.swift`, adapted from the working four-deck AX helper but limited to decks 1 and 2, with synchronous direct discovery of `Loop, Deck N` button titles and bounded fallback.
- Changes **one** compilation input in `BUILD_V21_DEV.command` from the legacy async two-deck Swift helper to the new synchronous helper.
- No modifications to live OSC parser, MIDI mappings, LED/OLED rendering, System One, mode chooser or four-deck worker.
- Its direct path may avoid part of the original ~3-second poll, but there are other initialization costs; relative total startup speed is not proven.

**Validation:** `bash -n`, local Swift frontend syntax parsing when available, exact source assertions and ZIP CRC pass. Native macOS compiler and physical two-deck startup still require user verification.

**Build:**
```bash
cd ~/Downloads && \
unzip -oq X1_v2.1_DEV_Integrated_Menu_Two_Deck_AX_Startup_Fix.zip -d X1_v2.1_Two_Deck_AX_Fix && \
cd X1_v2.1_Two_Deck_AX_Fix/X1_v2.0_Source_Candidate/X1_v2.0_Integrated_Headless_Kit && \
bash BUILD_V21_DEV.command
```
