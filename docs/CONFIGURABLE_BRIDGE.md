# Configurable two-instance bridge — implementation contract

**Status:** configuration proposal and example profiles, not wired into the existing compiled v2.0 binary. Both example files contain `device_id: null` by design; a user must select a controller before starting HID communication.

## Design
Maintain **one shared Rust/Swift codebase** with two independently installed menu-bar application bundles or two profile-specific launchers. Deck assignments are read from each instance's configuration at startup, not compiled into a Decks 3/4 fork. Preserve the original v2.0 app and preferences until migration is explicitly tested.

- [Bridge A example](../config/bridge-a.example.json): Decks **1/2**.
- [Bridge B example](../config/bridge-b.example.json): Decks **3/4**.
- On a **single physical X1**, choose either profile for hardware use; the other application may run in monitoring/simulator mode but **must not** open the same device.
- On **two physical X1s**, select the stable identity of each controller separately; fail closed if either instance claims the same device.

## Profile schema v1

| Property | Type / rule | Purpose |
| --- | --- | --- |
| `schema_version` | integer, exactly 1 | Reject unknown config versions |
| `instance_id` | nonempty slug, unique among running instances | Own application state namespace |
| `display_name` | nonempty string | Menu-bar identification |
| `deck_pair` | ordered pair of distinct integers in range 1–4 | Left and right controller sides |
| `midi_endpoint` | nonempty string; unique across running instances | Isolated CoreMIDI virtual destination |
| `controller.selection` | `explicit` | Prevent accidental first-matching-device ownership |
| `controller.device_id` | stable HID identity string or null | null means not connected; never auto-claim |
| `telemetry.mode` | `shared` | One process owns OSC bind, distributes deck-scoped events |
| `telemetry.socket_name` | known local IPC service identifier | Read-only telemetry source; secure access |
| `waveform.mode` | `shared_readonly` | Never start competing System One receivers |
| `modifier.scheduled_note` | integer MIDI note 0–127 (default/example 36) | Pair normal/scheduled mappings |

Deck `deck_pair` is **not** an arithmetic offset applied to arbitrary MIDI codes. Keep existing physical note/CC mappings intact, and use a deck-specific djay MIDI mapping export for each profile. Actual Decks 3/4 keypaths and scheduled action targeting require an exported mapping from djay Pro 6 and hardware verification.

## Required runtime validation

1. Parse JSON with strict unknown-field rejection and validate schema/version/field types.
2. Refuse identical decks in one profile, invalid deck indices, malformed device identity, or an empty MIDI endpoint.
3. Across live instances: reject duplicate `instance_id`, `midi_endpoint`, or physical `device_id`; optionally warn or refuse overlapping deck pairs so commands cannot unintentionally affect the same deck.
4. Acquire HID ownership atomically via an OS lock **scoped to the device identity**; validate real OS/HID behavior on macOS.
5. Keep each instance's config, logs, cache, lifecycle and PID state in separately namespaced locations. Never use blanket kill-by-process-name.
6. On config changes to deck assignment, stop MIDI dispatch, validate destination mapping and telemetry, clear stale feedback, then restart the affected instance; do not hot-swap during a live DJ set.
7. Provide a clear menu-bar selector: `Controller`, `Left Deck`, `Right Deck`, `MIDI Mapping Status`, `Telemetry Status`, and `Apply / Restart`. Persist changes atomically and provide a rollback profile.
8. If Decks 3/4 OSC/AX/System One telemetry is unsupported, display `unavailable` rather than showing stale Decks 1/2 information.

## Suggested macOS profile locations

- Existing v2.0: **do not migrate or overwrite automatically**.
- Configurable Bridge A: `~/Library/Application Support/X1djayBridge/bridge-a/config.json`
- Configurable Bridge B: `~/Library/Application Support/X1djayBridge/bridge-b/config.json`

The bundles must have distinct bundle identifiers; these profiles are illustrative, not final signed app names.

## Test matrix with one X1

1. Select A, verify Decks 1/2 note and CC delivery (no regressions).
2. Close A's HID connection, select B, verify Decks 3/4 mapped notes, scheduled actions, FX, hotcues and loops.
3. Launch both processes: only the selected instance may own HID; duplicate ownership must produce an explicit error.
4. Inject MIDI to the other instance's isolated test input and confirm neither controller port emits commands to the wrong deck.
5. Simulate lost telemetry and USB replug: neither instance steals the other's device; never silently restart System One.
6. Once a second X1 is available, verify simultaneous two-controller USB assignment, MIDI/LED/OLED feedback and independent restarts.

## Open integration dependency

The complete local `X1_v2.0_Integrated_Headless_Kit` Rust/Swift rebuild source and a djay Decks 3/4 export are **not in this GitHub repository**. Integrating a config parser into the binary, implementing the UI, rebuilding the app and hardware tests remain outstanding.

## Startup-selected mode and AX policy (current decision)

The app **asks for 2-deck or 4-deck mode on every startup** before launching any helper. This explicit selection determines AX element discovery and controller/deck assignments; **no automatic djay layout detector is required**. See [startup mode and waveform safety](AUTO_LAYOUT_AND_WAVEFORM_POLICY.md).

In 4-deck mode the System One receiver **must never be launched**, and waveform connection/zoom menu commands must be hidden or disabled. The center OLED uses BPM/status instead. In 2-deck mode, waveform connection remains strictly manual before loading tracks. These constraints supersede the preliminary `waveform.mode: shared_readonly` example profiles, which will be revised when the local Rust/Swift source is integrated.
