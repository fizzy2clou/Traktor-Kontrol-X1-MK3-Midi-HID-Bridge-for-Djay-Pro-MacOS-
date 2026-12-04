# djay Pro 6.0 MIDI mapping — X1 MK3 Bridge Two Banks

This guide is derived from the supplied `X1 MK3 Bridge Two Banks(1).djayMidiMapping` export. It is an **XML Apple property list** with `editor = djay Pro-6.0`, `endpointName = X1 MK3 Bridge`, **90 mapping entries**, and MIDI channel field `0` throughout. The mapping was reviewed for obvious personal metadata; no user name, email, account identifier or music-library path was found.

**Status correction (December 4, 2026):** The mapping is documented but not stored as a standalone file in `main`. The [published v2.0 release](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0) describes an included mapping. Its exact filename/contents in the release ZIP have not been independently rechecked for this documentation update. Do not assume the mapping is absent from the published release. Hardware/button assignments and all scheduled actions should receive a final on-device test before public release. The mapping's MIDI message numbers below are exact; physical button labels must be cross-checked against the X1 bridge.

## Key idea: normal actions and pre-triggering

The mapping uses `application.modifierValueToggle` on **MIDI note 36** (midiMessageType `1`) to set **`modifier1`** between values `0` and `1` (export parameters: `modifier1`, `1`, `0`). The condition on each paired action decides what djay does:

| State | Condition in mapping | Result |
| --- | --- | --- |
| Normal | `modifier1 == 0` | Direct loop, play/pause, hotcue or Neural Mix action |
| Scheduled / pre-trigger | `modifier1 == 1` | djay's corresponding **Scheduled** action |

**Do not confuse this djay software modifier with the bridge's MENU hotcue/FX bank selection.** The exported mapping does not establish whether the two bank/modifier states coincide physically.

A scheduled action requests djay to perform the transition at its phrase/quantization trigger, rather than immediately. The precise scheduling point is determined by djay's phrase-trigger settings and must be tested in djay Pro 6.0.

## Paired direct and scheduled actions

All values in the next table are **note numbers** with `midiMessageType = 1`, `midiChannel = 0`.

| Deck | MIDI note | Normal action (`modifier1 == 0`) | Scheduled action (`modifier1 == 1`) |
| --- | ---: | --- | --- |
| 1 | 39 | `autoLoopOnOff` | `autoLoopOnOffScheduled` |
| 2 | 41 | `autoLoopOnOff` | `autoLoopOnOffScheduled` |
| 1 | 58 | `playPause` | `playPauseScheduled` |
| 2 | 62 | `playPause` | `playPauseScheduled` |
| 1 | 50–53 | `cueOrJumpIfAlreadySet1…4` | `scheduleCuePoint1…4` |
| 2 | 54–57 | `cueOrJumpIfAlreadySet1…4` | `scheduleCuePoint1…4` |
| 1 | 82–85 | `cueOrJumpIfAlreadySet5…8` | `scheduleCuePoint5…8` |
| 2 | 86–89 | `cueOrJumpIfAlreadySet5…8` | `scheduleCuePoint5…8` |
| 1 | 66 | `unmixerCrossfadeSwitchLeftInstrumental` | `unmixerScheduleCrossfadeSwitchLeftInstrumental` |
| 1 | 67 | `unmixerCrossfadeSwitchRightAcapella` | `unmixerScheduleCrossfadeSwitchRightAcapella` |
| 2 | 70 | `unmixerCrossfadeSwitchLeftInstrumental` | `unmixerScheduleCrossfadeSwitchLeftInstrumental` |
| 2 | 71 | `unmixerCrossfadeSwitchRightAcapella` | `unmixerScheduleCrossfadeSwitchRightAcapella` |

**Neural Mix terminology:** the mapping explicitly names **Instrumental** and **Acapella** crossfade switches; the scheduled variants are separate mapped actions, not guessed MIDI velocity values.

## Other controls in the export

The table below distinguishes MIDI *notes* (mapping field `midiMessageType = 1`) from MIDI *CCs* (`midiMessageType = 3`). All use mapping channel field `0`.

| Function | Deck 1 | Deck 2 | MIDI type |
| --- | --- | --- | --- |
| Tempo/speed | CC 40: `turntable1.speed` | CC 41: `turntable2.speed` | CC |
| Loop duration encoder | CC 21: `autoLoopDurationRotary` | CC 20: `autoLoopDurationRotary` | CC |
| Track load | Note 38: `loadTrack` | Note 40: `loadTrack` | Note |
| Play/Pause | Note 58 | Note 62 | Note |
| BPM Sync | Note 61: `bpmSync` | Note 65: `bpmSync` | Note |
| Cue/return (play-state aware) | Note 59: `cuePositionOrJumpConsideringPlayState1` | Note 63 | Note |
| Mute until cue | Note 60: `muteUntilCue` | Note 64 | Note |
| Jump back 8 beats | Note 68: `skipBackward8Beats` | Note 72 | Note |
| Jump forward 8 beats | Note 69: `skipForward8Beats` | Note 73 | Note |
| Instant FX 1–4 | Notes 42–45: `instantFx1…4` | Notes 46–49 | Note |
| Instant FX 5–8 | Notes 74–77: `instantFx5…8` | Notes 78–81 | Note |
| Library browse | CC 22 and CC 23: `musicLibrary.libraryRotary` (both `flipped = true`) | Shared mapping, not deck-specific | CC |
| Application modifier | Note 36: `application.modifierValueToggle` | Shared | Note |

There is also a note 37 entry with `keyPath = turntable1` (a generic deck reference, not a named function), and CC 42–47 entries without a `keyPath`. Their exact purpose **cannot be determined from the export alone**; do not document them as active commands without an on-device check.

## Bank 1 vs Bank 2

The X1 bridge's MENU bank mechanism maps FX slots **1–4** and hotcues **1–4** in Bank 1, then FX slots **5–8** and hotcues **5–8** in Bank 2. In the export, those are distinct MIDI note ranges (see above). Which physical button sends each note is determined by the Rust bridge and should be documented against the hardware after verification.

The mapping includes 16 active-pad color values and 16 dimmed-pad values in `userInfo`. These are general feedback palettes, **not** proof that every pad has a particular physical LED color; the bridge also implements its own lighting.

## Importing and testing

1. Install and launch the working **X1 djay Bridge v2.0** and connect the controller.
2. Import the reviewed `.djayMidiMapping` in djay Pro 6's MIDI mapping settings and select the **X1 MK3 Bridge** virtual MIDI endpoint.
3. Confirm play, Sync, loops, hotcues, Neural Mix and FX in normal modifier state.
4. Switch the mapped `modifier1` state (note 36) and check that play, loops, cues 1–8 and both Neural Mix modes **schedule** their actions instead of acting immediately.
5. Repeat on both decks and both X1 MIDI banks. Verify the tempo encoders, feedback colors, LED state, zoom and BPM displays; check that modifier state can always return to normal.
6. Ensure scheduled changes happen at djay's intended timing; document the user's exact phrase-trigger configuration if it affects operation.

**Safety:** The System One waveform connection may unload djay's decks and alter audio routing. Connect waveforms before loading tracks. Never reconnect during a live set.

References: [djay MIDI mapping](https://help.algoriddim.com/user-manual/djay-pro-mac/hardware/midi-mapping/mapping) and [sharing mappings](https://help.algoriddim.com/user-manual/djay-pro-mac/hardware/midi-mapping/sharing).

## Publication status

The guide is tracked in Git. The v2.0 release notes indicate the mapping is included in the binary distribution, but the release archive must be inspected to confirm its precise contents and correspondence to the documented export. Physical hardware validation remains recommended.
