# Shared HID CoreMIDI identity diagnostic — 2026-12-04

**Observed:** The user confirmed a previous standalone test created `X1 MK3 Bridge 3/4 OUT` and routed the physical X1, but djay Pro showed an empty mapping for that detected port. The known-good full v2.1 application showed the user's original Decks 3/4 mapping without reimporting.

## Source comparison and test patch

The existing working bridge initializes **two** virtual MIDI endpoints for each profile:

- Output client `X1 MK3 Bridge 3/4`; virtual source `X1 MK3 Bridge 3/4 OUT`
- Input client `X1 MK3 Bridge 3/4 Feedback`; virtual destination `X1 MK3 Bridge 3/4 IN`

The original standalone dual-HID test created the output source only. Its client name and output name already matched the working bridge, contrary to the earlier guess that the names differed.

A new isolated source candidate `X1_v2.1_DEV_Shared_HID_MIDI_Identity_Test.zip` adds the missing feedback virtual input for both deck pairs and holds it alive for the duration of the diagnostic. It also includes a small **read-only** `MIDI_ID_REPORTER.c` using CoreMIDI to print endpoint names and `kMIDIPropertyUniqueID` values while the test process runs; this provides evidence for whether djay may be distinguishing devices beyond their names.

Build/test using `TEST_SHARED_HID_DUAL_MIDI.command`, which compiles the reporter with Apple's clang, runs Rust tests and launches the standalone HID/MIDI test. It does not edit or import any `.djayMidiMapping`, touch the working app, or start System One.

**Key limitation:** A matching output/feedback name pair does **not** guarantee that djay remembers a mapping. The CoreMIDI UniqueID of freshly created virtual endpoints may differ between processes. If the mapping remains empty, do not keep modifying mappings blindly; compare the CoreMIDI endpoint identity of the known-working app versus this prototype, then design a stable device identity or integrate shared HID in the same supervisor rather than replacing the endpoint provider.

**Validation:** source transformation checks, ZIP integrity and shell syntax locally. **Not validated:** macOS C/Swift/Cargo compilation or mapping persistence. Previous standalone routing prototype was hardware-tested by the owner and reported its routing initialization, but its djay mapping was empty.

This is experimental and belongs only in draft PR #3.
