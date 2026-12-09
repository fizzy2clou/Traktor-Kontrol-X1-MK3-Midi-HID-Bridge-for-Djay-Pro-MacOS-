# v2.1 RC2 — compiled app and source community release

**Status (December 7, 2026):** Owner-tested with one X1 MK3 on Apple Silicon macOS. The latest reported working source ZIP is **`X1_v2.1_RC2_AX_BPM_Time_Display_Menu_BUILD_FIX.zip`**, SHA-256 **`03abc5c807a52de5171531292d3883b999131f79b338190e2ffa8dae11fb3288`**. It supersedes the earlier RC2 ZIPs for new downloads. This documentation update does not upload or replace GitHub Release assets: verify that the named ZIP is attached before announcing a GitHub download.

This is a **source package**, not a prebuilt, signed or notarized app. The download must contain the Rust/Cargo project, vendored Encdr, Swift menu-bar sources, mapping files, required build scripts and complete third-party notices. Follow the source archive's `GITHUB_RELEASE_NOTES_V21_RC2.md` and its build instructions. Run `bash BUILD_V21_DEV.command` from the `X1_v2.0_Source_Candidate/X1_v2.0_Integrated_Headless_Kit` directory; a separate app is built into Downloads.

## Compiled macOS 26-compatible application (recommended; asset upload by maintainer)

Prepared filename: **`X1_v2.1_RC2_Compiled_macOS26_Compatible_With_Notices_REVIEW.zip`**  
SHA-256: **`f8770a984c1cd55f08b2b18ca2064c54838b81b99440c5d2303e47e4139197b0`**  
Contents: compiled Apple Silicon `X1 djay Bridge v2.1 DEV.app`, matching djay MIDI mapping, collected licenses/notices, and `README_INSTALL_COMPILED.txt`.

Use the [installation guide](INSTALLATION.md) to install and open the app. **No Rust/Swift build is needed.** This replacement fixes an earlier ZIP whose bundled Swift executables required macOS **27.2**. All executables in the corrected ZIP declare **macOS 13.0** as their minimum and are Apple Silicon ARM64; the maintainer confirmed successful launch on **macOS 26.7.3**. That does not guarantee compatibility on every Mac. Do not distribute the earlier incompatible compiled ZIP. The compiled package is **not notarized**, and the included third-party notice inventory is expressly marked incomplete. The older source ZIP is still a developer/debugging distribution, but its build settings may reproduce the macOS 27.2 problem. Developers building for macOS 26 should instead use `X1_v2.1_RC2_macOS26_Deployment_Target_Build_Fix.zip` if attached to the release. **This documentation update does not upload a release asset**; the GitHub maintainer must attach the compiled ZIP to the Release separately before claiming a working download.

## Live BPM and OLED time display (latest RC2 update)

- **Four-deck mode:** live Accessibility BPM monitor covers **Decks 1–4**, with OSC BPM retained as a fallback. The original two-deck AX BPM monitor is unchanged.
- **Menu item:** **Show remaining track time**, checked by default. Checked shows a negative remaining-time value such as `-03:14`; unchecked shows elapsed time such as `01:46`. The setting applies to both outer time OLEDs of every connected controller, in **2-deck mode** and **4-deck mode** (one or two X1s).
- The menu can be toggled while the bridge is running, without restarting djay or reconnecting the controller. The menu app remembers the preference with macOS UserDefaults. The workers poll a process-scoped setting file; if unavailable, they default to remaining time.
- Track progress bars, loop-size initialization, MIDI mappings, LEDs, assignment confirmation, and optional two-deck System One waveforms are not intentionally changed by the time-display update.
- The owner reports that the corrected build is working. This is not an independent multi-Mac certification, and **two physical X1s simultaneously remain unverified**.

## Startup behavior

Every launch: choose **2 Decks** or **4 Decks**. Two-deck mode retains original MIDI, LEDs, OLEDs, AX/OSC and optional manual System One waveforms.

Four-deck mode detects one or two X1s (no System One). It shows **1 / djay / 2** on the first and **3 / djay / 4** on the second, if connected, then shows **Keep / Swap / Cancel**.

- **One X1:** Keep controls Decks 1/2; Swap changes the displayed OLEDs to 3/4 and controls Decks 3/4; Cancel aborts.
- **Two X1s:** Keep uses 1/2 + 3/4; Swap exchanges their assignments, displays updated numbers, and starts automatically; Cancel aborts.
- The shared HID runtime uses distinct virtual CoreMIDI OUT/IN pairs for Decks 1/2 and Decks 3/4, independent LED/OLED feedback, and four-deck OSC and direct AX startup metadata.
- Hardware disconnect should fail closed rather than silently reassigning decks.

## Verification, caution and community testing

**Owner tested:** one X1 with 2-deck mode and 4-deck mode in both deck-pair choices; unified Keep/Swap confirmation; actual loop-size initialization; live OLED time/progress, LEDs and MIDI mappings.

**Not tested:** simultaneous operation with two physical X1s, actual dual-device Swap OLEDs, and disconnect safety while using two physical devices. These features are experimental, offered for volunteer debugging without a support or success guarantee. Do not test on stage.

**Important:** manually connecting the optional System One waveform receiver in 2-deck mode may unload djay decks or affect audio routing; enable before loading tracks.

For a dual-device bug, report macOS/djay versions, physical USB topology, Keep/Swap choice, visible OLED deck numbers, MIDI endpoints, controller-specific MIDI/LED/OLED symptoms and sanitized logs. Do not include personal media metadata, home paths or other sensitive data.

The project is unofficial and not affiliated with Native Instruments or Algoriddim. Preserve source licenses and `THIRD_PARTY_NOTICES`. The combined Rust bridge is GPL-3.0-or-later due to Encdr; upstream and original code retain their applicable terms.

## Publication checklist

1. GitHub repository owner creates a **pre-release** tagged `v2.1-rc2` at the intended source commit and explicitly marks **pre-release**.
2. Upload **both** the compiled app asset `X1_v2.1_RC2_Compiled_macOS26_Compatible_With_Notices_REVIEW.zip` (SHA-256 `f8770a984c1cd55f08b2b18ca2064c54838b81b99440c5d2303e47e4139197b0`) and the matching source asset `X1_v2.1_RC2_AX_BPM_Time_Display_Menu_BUILD_FIX.zip` (SHA-256 `03abc5c807a52de5171531292d3883b999131f79b338190e2ffa8dae11fb3288`). Prefer attaching the macOS 26 deployment-target-fixed source ZIP as well, so developers can reproduce a compatible app. Keep a source archive for community debugging and redistribution audit.
3. Update the GitHub Release description to mention **four-deck AX BPM** and **Show remaining track time** (works in 2-/4-deck mode). Confirm the actual asset download and checksum before linking it from the repository README.
4. Keep v2.0 release assets available for rollback. Never claim a prebuilt app or a fully validated two-controller rig.
