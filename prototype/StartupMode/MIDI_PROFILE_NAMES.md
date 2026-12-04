# Stable CoreMIDI endpoint names

Two-deck mode: `X1 MK3 Bridge OUT` and `X1 MK3 Bridge IN` (unchanged from v2.0).

Four-deck mode: A uses `X1 MK3 Bridge 4D A OUT` / `IN`; B uses `X1 MK3 Bridge 4D B OUT` / `IN`.

These are **names**, not deck target mappings. The v2.1 development source patch `patch_midi_profiles_v21.py` provides the naming logic and defaults to two-deck mode; the Swift menu blocks actual four-deck launch until correct routing is implemented. See [development design](../../docs/MIDI_PROFILES_2D_4D_V21.md).
