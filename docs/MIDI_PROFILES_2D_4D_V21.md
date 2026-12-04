# MIDI endpoint separation — v2.1 development

The **two-deck endpoint names remain byte-for-byte unchanged**:

- Two-deck input in djay: `X1 MK3 Bridge OUT`; feedback: `X1 MK3 Bridge IN`.
- Four-deck Controller 1/2: `X1 MK3 Bridge 4D 1/2 OUT`; feedback: `X1 MK3 Bridge 4D 1/2 IN`.
- Four-deck Controller 3/4: `X1 MK3 Bridge 4D 3/4 OUT`; feedback: `X1 MK3 Bridge 4D 3/4 IN`.

Each djay port can have its own MIDI mapping. In the final four-deck app, Controller 1/2 targets Decks 1/2 and B targets 3/4. Different port names are a prerequisite for independent mappings, **not proof of working Deck 3/4 control**. The actual 4D 3/4 mapping still requires an exported djay Pro 6 example and hardware tests.

The source distribution updated from the owner-supplied v2.0 archive introduces `patch_midi_profiles_v21.py` into the staged Rust build. It reads `X1_MIDI_PROFILE` with allowed values `two`, `four-a`, `four-b`; default `two`. The currently verified v2.1 Swift menu continues to **block all four-deck bridge startup**, since existing MIDI events, AX reader and OLED feedback are still two-deck-oriented.

The source kit additionally includes `MIDI_ENDPOINTS_PROBE.swift` and `TEST_MIDI_ENDPOINTS.command` to test actual virtual CoreMIDI enumeration safely on macOS without opening HID, sending notes, or creating System One endpoints. Run after quitting v2.0/v2.1:

```bash
cd ~/Downloads
unzip X1_v2.1_DEV_MIDI_Profiles_Source.zip
cd X1_v2.0_Source_Candidate
cd X1_v2.0_Integrated_Headless_Kit
bash TEST_MIDI_ENDPOINTS.command four
```

While the Terminal command is waiting for Return, inspect djay Pro 6 MIDI settings for both distinct virtual devices. Press Return to remove those temporary test ports. If you've previously extracted this source folder, rename/move that existing copy first so `unzip` does not mix versions; never overwrite the verified v2.0 install.

**Validation performed:** Python patch syntax, anchored edits against archived Rust source, Bash script syntax, ZIP integrity. **Not done:** Apple Silicon Cargo rebuild of this new kit, CoreMIDI runtime validation in djay, Decks 3/4 mapping, or hardware control. The previous version of the startup chooser was user-confirmed working on Mac.

This experiment remains on [draft PR #3](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/pull/3); no published release files are changed.
