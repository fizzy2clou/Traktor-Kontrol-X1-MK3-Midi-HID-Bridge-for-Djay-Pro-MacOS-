# djay layout-aware X1 mode — implementation specification

## Decision (2026-12-04)

Use automatic djay Pro 6 **layout detection** (2-deck versus 4-deck) based on the verified approach in [fizzy2clou/ddj-bridge DDJBridge.swift](https://github.com/fizzy2clou/ddj-bridge/blob/main/DDJBridge.swift), specifically `DjayBPMReader.detectLayout()`, rather than requiring the user to switch modes manually.

**In 4-deck layout, System One waveform emulation and waveform rendering are disabled by policy, including for Decks 1/2.** This is a deliberate product decision after tests did not observe Decks 3/4 waveform packets. The waveform decoding source does not establish a general 4-deck capability.

Keep configuration separate from observation:
- `layout`: inferred from the current djay user interface; values `2`, `4`, `unknown`.
- `controllerAssignments`: persistent user choice (e.g. Controller A -> 1/2, Controller B -> 3/4), never inferred solely from layout.
- `waveformsEnabled`: derived from layout and explicit user connectivity state. Never silently connect the virtual System One endpoint when switching back to two decks.

## Reusable algorithm from ddj-bridge

In `DDJBridge.swift`, the exact method at lines approximately 984–1006:
1. Require macOS Accessibility trust: `AXIsProcessTrusted()`.
2. Find a running app with a bundle identifier containing `algoriddim` and a localized name containing `djay`.
3. Read its `kAXMenuBarAttribute`, enumerate immediate `kAXChildrenAttribute`, and read each child's `kAXTitleAttribute`.
4. Return `4` if a menu title equals `Deck 4`; otherwise `2` if a menu title equals `Deck 2`; otherwise `0`.
5. Run the scan on a background queue once per second. Track an `activeLayout` and avoid overlapping scans. Do not change active mode for an inconclusive `0` result.
6. On a confirmed change, wait for active AX readers to be idle, then reset cached AX element references; DDJ bridge uses `pendingLayout` to serialize that transition.

The exact English menu titles are locale-sensitive: test localized djay menus. The code is public in the related project, but should be adapted into a standalone X1 detector rather than copied with its DDJ-specific BPM state.

## Mode transitions and waveform safety

| Detection | X1 policy | System One |
| --- | --- | --- |
| 2 | Operate one controller on user-selected deck pair (normally 1/2); 3/4 assignment may be unavailable depending on mapping | Allow **explicit** user Connect Waveforms before tracks are loaded; preserve prior manual disconnect state |
| 4 | Assign A to 1/2, B to 3/4 if selected/connected; single X1 may choose either pair for testing | Do not create/connect an emulated receiver, do not request new waveforms; blank waveform regions and show deck BPM/status |
| unknown | Preserve last safely confirmed layout, show diagnostic status; on a cold start fail into **waveform-off** state | Never autoconnect |
| 4 -> 2 | Safely release Deck 3/4-specific AX state and update menu indicators | **Stay disconnected** until user explicitly connects before loading tracks |
| 2 -> 4 | Prepare to enter four-deck mode without interrupting a live set | **Do not automatically disconnect an active System One device during playback**: connecting/disconnecting can change routing or unload decks. Prompt for a deliberate, safe transition instead; immediately suppress waveform rendering while pending |

Important safety nuance: a strict unconditional disconnect on detecting four-deck mode could disrupt djay. We therefore disable waveform display at once, but transition the underlying virtual MIDI endpoint only via an explicit safe user action when active. No automatic reconnect, no 'silent force' of device teardown.

## Proposed X1 state machine

```text
layout: unknown | two | four
waveform: disconnected | connected_two_deck | requires_safe_disconnect
controller A: selected HID identity + assigned deck pair
controller B: selected HID identity + assigned deck pair (optional)
```

- `two`: show existing waveforms when already connected and valid; otherwise show djay logo or status/BPM. Use AX for BPM.
- `four`: show text/status, no waveform samples; keep MIDI, lights, hotcues, loop, FX, scheduling and independent BPM for all active assigned decks.
- `unknown`: preserve last confirmed layout if credible; otherwise default to a safe non-waveform mode.
- Avoid changing deck assignments when djay changes layout without confirming that the intended X1 controller and corresponding CoreMIDI mapping exist.
- If AX permission is denied, show `Layout detection unavailable` and allow manual fallback, with waveform-off defaults.
- Allow UI language/locale tests; exact `Deck 4` / `Deck 2` labels may be absent outside English.

## Validation

- With one physical X1: toggle djay layout 2 -> 4 -> 2; verify detector result, status OLED output, and no forced waveform reconnection; exercise Deck 1/2 and Deck 3/4 profiles separately.
- Launch in four-deck mode: waveform receiver never starts, and no System One MIDI endpoints are created by the new application.
- Switch 2 -> 4 with waveform receiver active: waveform *display* immediately suppressed and a safe disconnect prompt appears; assert no unsolicited connect/disconnect while tracks are loaded.
- Switch 4 -> 2: no automatic System One connection; user must explicitly connect before loading tracks.
- Missing accessibility trust / localized menu / djay not running: unknown result, clearly reported, no speculative deck count.
- With two X1s: ensure independently selected HID devices and no cross-deck MIDI/feedback leakage.

## Integration status

Specification and reference source only; complete X1 v2.0 buildable Rust/Swift source is not currently published in this repository. No compiled Mac app is changed by this commit.
