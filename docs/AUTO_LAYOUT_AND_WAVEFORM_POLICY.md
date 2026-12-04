# Startup-selected X1 operating mode and Accessibility policy

**Decision, 2026-12-04:** A new configurable X1 bridge asks the user on **every startup** to choose **2-deck** or **4-deck** mode. This choice — **not automatic detection of djay's current layout** — is the source of truth for controller assignment, macOS Accessibility (AX) readers, MIDI mapping and waveform behavior. This decision supersedes the earlier automatic-layout plan.

This specification applies to the future configurable application. The working v2.0 binary is not changed by this documentation.

## Startup must be gated

Before starting *any* X1 HID connection, per-deck worker, MIDI endpoint, OSC helper or System One receiver, show a startup dialog with two unselected options:

- **2 Decks:** one X1 controls djay Decks 1 and 2; manual System One waveform connection remains available.
- **4 Decks:** Controller A controls Decks 1 and 2; optional Controller B controls Decks 3 and 4; System One waveforms are completely disabled. For testing with one X1, allow choosing which of the two deck pairs it controls.

Actions: **Start** (only enabled after choosing) and **Quit**. Cancel/close exits without launching helpers. Do not auto-resume a saved mode. The last choice may be shown as informational text, but is not silently applied.

## Source of truth

`selectedMode` is an explicit enum `two` or `four` established once during the startup gate. It is immutable until the user quits and restarts the new bridge.

- **No layout polling and no automatic mode transition.** Remove the proposed `checkLayout()`, `activeLayout`, and `pendingLayout` coordination that existed only to switch between layout modes.
- **AX readers still need mode-specific selectors.** Take the deck count and deck identity as explicit arguments to deck-specific AX readers, then discover and cache the appropriate Accessibility nodes for that chosen layout.
- **No assumption that two-deck AX element paths work in four-deck UI.** Adapt element matching and traversal based on the chosen mode; use existing `ddj-bridge` selectors/readers as reference where appropriate.
- Each controller keeps independent per-deck BPM, time, play, sync and other feedback state. A missing AX element is **unavailable**, never borrowed from another deck or stale cached content.
- The app can show a **non-blocking warning** when AX elements aren't found for the selected mode, but must **not silently switch modes**. Missing or contradictory AX nodes are not themselves definitive evidence of the djay layout.
- On djay relaunch, loss of AX permissions or AX tree changes, refresh the selected-mode readers and display diagnostics; keep the startup choice.

## Waveform safety invariant

**4-deck mode: zero System One connection paths.**

- Never start the System One helper or instantiate the emulated MIDI endpoint.
- Hide/disable both **Connect Waveforms** and **Disconnect Waveforms** menu commands, along with waveform zoom menu actions.
- Do not display waveform samples on either controller's center OLED. Show deck number, BPM and other safe status information instead.
- Prevent helper launch at the supervisor and lower-level worker gates; a greyed-out menu is insufficient.
- No automatic connection or disconnection is triggered by djay's layout; mode changes require a full app restart.
- A previous 2-deck session's cache, defaults, helper auto-start setting or stale process must not reconnect System One. Perform an owned-process preflight; never kill unrelated processes or tear down a connection mid-set without explicit user choice.

**2-deck mode:**
- Retain manual **Connect Waveforms** and **Disconnect Waveforms** UI.
- Never connect automatically at launch. Connecting can unload djay decks and change audio routing; the user must connect **before loading tracks**.
- Keep existing waveform renderer and zoom only for the explicitly connected 2-deck session.

## MIDI routing and hardware

A single menu-bar app owns up to two controller sessions:
- `two`: controller A -> Decks 1/2.
- `four`: controller A -> Decks 1/2, controller B -> Decks 3/4; one-X1 test mode allows user to choose A or B, not both simultaneously.
- Each X1 must be selected by a stable physical HID identity where available, not VID/PID alone. No two workers can claim the same device.
- Use distinct CoreMIDI virtual endpoints and correct, separately verified djay Pro 6 deck mappings, including scheduled actions.
- Keep OSC collection shared and deck-indexed; do not bind UDP 10000 twice.

## Startup flow

```text
new app launched
    -> startup dialog (no helpers running)
    -> user explicitly chooses two or four
    -> config/AX reader selection + controller selection
    -> validate assignments, mapping and owned resource state
    -> start chosen workers
       two: 2-deck AX + optional manual System One connect
       four: 4-deck AX + no System One creation, menu disabled
```

## Validation matrix

1. Launch, cancel dialog: no helper/port/controller access.
2. Choose 4-deck with no System One helpers: no System One endpoints, no waveform menu or cached waveform rendering.
3. Choose 4-deck after prior 2-deck session: no persisted setting reconnects waveform helper.
4. Choose 2-deck: original 1/2 behavior, explicit Connect action works only when user invokes it.
5. Change djay UI layout while X1 app is running: X1 **does not switch mode**. Instead fail safely for unreadable AX fields and advise restart with the matching mode.
6. Simulate denied AX permissions: no wrong-deck values or phantom mode switching.
7. With one physical X1, test Decks 1/2 and Decks 3/4 routing in separate sessions; with two devices, test independent HID assignment, feedback and reconnect.
8. Verify 4-deck MIDI note/CC mapping and scheduled modifier on both deck pairs before release.

## Reference and integration status

The existing [ddj-bridge DDJBridge.swift](https://github.com/fizzy2clou/ddj-bridge/blob/main/DDJBridge.swift) demonstrates mode-aware AX discovery, including Decks 3 and 4. Its automatic layout detector `detectLayout()` is **not needed for X1 mode selection**; use the relevant deck-specific AX readers and selectors instead.

The public X1 repository does **not** currently contain the complete buildable Rust/Swift v2.0 application source. This is the agreed implementation contract; no compiled app has been modified or verified.
