# v2.0 public release checklist

> **Status correction (December 4, 2026):** [v2.0 was publicly released on December 3, 2026](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0), with separate binary and source `REVIEW` ZIP attachments. Many checkboxes and “not published” statements below are **historical records from before publication**. Publishing did not automatically complete their privacy, licensing, source correspondence or second-Mac verification. These outstanding checks remain relevant.

The developer reports the integrated v2.0 app **builds and works on the development Apple Silicon Mac**. This is not the same as a completed public release.

- [x] Rust release build and center-waveform unit tests passed locally.
- [x] Headless System One Swift receiver compiled on the developer Mac.
- [x] Developer confirmed end-to-end application behavior.
- [ ] Generate compiled release ZIP from **verified v2.0 app**, not from a source-only ZIP.
- [ ] Audit **that exact generated ZIP** for personal information, logs, binary strings, signing metadata and unwanted caches.
- [x] Owner approved MIT for original code; root LICENSE added to draft branch (pending merge).
- [ ] Include third-party copyright/MIT notices (Kyle Awayan, 2026) and check `vendor/encdr`/all other dependencies.
- [ ] Receive and inspect final djay Pro 6 `.djayMidiMapping` with pre-trigger actions.
- [ ] Verify mapping installation, both decks, both banks, Sync on/off, play, hotcues, loops, Neural Mix acapella/instrumental, pre-trigger configuration and lighting.
- [ ] Test the generated installer **on a second Apple Silicon Mac**; confirm permissions/Gatekeeper instructions without globally disabling macOS safeguards.
- [ ] Ensure only intended source, mapping, docs, and release binaries are published; no logs/cache/build outputs.
- [x] Publish v2.0 binary and source ZIP release assets (December 3, 2026). [ ] Independently inspect those exact release assets, check checksums, notices and reproducible source correspondence.
- [x] Correct the README release links and current publication status (December 4, 2026).

**Runtime safety warning:** System One Connect may unload both djay decks or change audio routing. Connect only before loading tracks, not during a performance.


### Results from user-supplied v2.0 artifacts (2026-12-03)

- [x] Received and parsed djay Pro 6.0 mapping; documented 90 entries, both decks, note/CC ranges, software modifier and scheduled play/loop/hotcue/Neural Mix actions.
- [x] Preliminary scan of supplied mapping and release ZIP for common credentials, text emails and filenames.
- [ ] **Privacy blocker:** remove/remap local `/Users/...` build paths embedded in the Rust and Swift binaries; repeat scan on rebuilt release.
- [ ] Repackage without `__MACOSX/` AppleDouble entries.
- [ ] Validate scheduled mapping actions and MIDI modifier with real hardware.
- [ ] Confirm full third-party license attributions in compiled package.

### Clean candidate verification — 2026-12-03

- [x] Rebuilt candidate static privacy scan found no previously identified personal build paths; macOS ZIP metadata removed.
- [x] Developer reports the rebuilt candidate works as expected on their Mac.
- [ ] Independent second-Mac installation and complete third-party redistribution review remain unverified.
- [x] Owner approved MIT with copyright (c) 2026 fizzy2clou; root LICENSE staged on draft branch. Kyle Awayan's upstream MIT notice must remain separate.
- [ ] Publish complete buildable sources, including the base Cargo project and vendored dependency notices; the rebuild kit alone requires an external local checkout.

Tested candidate SHA-256: `c1a99f620f4261d58b62262f770042d4135f8aee1922aed981ffd0094f4477e9`.

The candidate is not yet a published release. Preserve the tested signed app unchanged when adding external documentation.

### Source archive review

- [x] Received original Cargo project, lockfile and vendored encdr 0.9.5.
- [ ] Exclude diagnostic logs containing private home paths, obsolete backups and compiled helpers from source distribution.
- [ ] **License blocker:** vendored encdr 0.9.5 declares GPL-3.0-or-later in Cargo.toml. The directly linked Rust executable must be distributed under compatible GPL terms with complete corresponding source and notices. Preserve original MIT grants and upstream MIT notices; do not represent the combined executable as MIT-only.
- [ ] Include full GPL license text, upstream copyright and modification notices, and review remaining dependencies and assets. Verify source rebuild correspondence before publishing binaries.

### Combined source candidate

- [x] Assembled base Cargo project and v2.0 rebuild kit into a single source review archive (156 files); generated inventory of 201 Cargo.lock packages.
- [x] Removed precompiled accessibility helper from source template; candidate script compiles supplied DjayAccessibility.swift and defaults to adjacent Cargo project. Shell syntax and ZIP integrity checked.
- [ ] Test modified source build on Apple Silicon and verify exact correspondence. The template helper and base archive helper have different hashes; source correspondence for the previously tested binary is not established.
- [ ] Verify Encdr upstream notices and local modifications, locked dependency license texts, Swift dependencies and asset rights. Source review archive is not release-cleared. No official release uploaded.

### Final combined-source build and binary audit (2026-12-03)

- [x] Combined source candidate built successfully on developer Apple Silicon Mac; all seven stages completed and three selected waveform unit tests passed (five filtered out).
- [x] Developer's codesign --verify --deep --strict reported valid on disk and designated requirement satisfied for the newly built app.
- [x] Final candidate ZIP integrity passed; six ARM64 Mach-O executables, no detected personal home paths, original username, private temporary paths or common credential patterns; mapping matches supplied original bytes. Static screening only.
- [x] Developer confirmed hardware functionality of this specific newly built candidate, including expected operation with X1 MK3 and djay Pro 6. Independent second-Mac testing remains unverified.
- [ ] Add original MIT and GPL text to binary distribution, verify all third-party notices and asset redistribution rights; publish corresponding source. Final candidate currently includes only upstream System One MIT license.

Final candidate SHA-256: `98b212e1ac0bd24fa0d2b365837137cdc4dad6ac7a153fbb2dae95d833ebd9c0`. No raw private build logs published. No release uploaded.

### Distribution review packages

- [x] Prepared separate binary and source review ZIPs with original MIT, GPL-3.0 and System One MIT license texts outside the signed app; original archive member bytes unchanged and ZIP integrity verified.
- [ ] Upstream Encdr notices/modifications, locked Rust and Swift dependency notices, and graphical asset redistribution rights remain unverified. Upstream web retrieval failed during this review. Do not publish as a cleared release yet.

Binary review ZIP SHA-256: `f31a42a9f1a1f6305aeda5cf29b05e3608fc0c83c171337378fe3e344334192d`.

Source review ZIP SHA-256: `93b14e5b75fd5a47506af12313776085d597be32a5dc9b56d3ac263dfbbff762`.

Neither ZIP has been uploaded to GitHub. The signed app is unchanged.

## Current download locations and pending source verification

- [Published binary ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Binary_With_Notices_REVIEW.zip)
- [Published source ZIP](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/download/v2.0/X1_v2.0_Source_With_Notices_REVIEW.zip)

The `main` tree does not contain the full v2.0 buildable source checkout, but a separate source archive **does** exist as a release asset. We have verified the GitHub attachment and filename, **not independently inspected its member list or rebuilt it in this documentation update**. Do not equate those two facts with missing source. Historical claims in the dated sections above that no assets were uploaded describe the earlier state before December 3. Compare the published ZIPs against candidate hashes before asserting byte-for-byte identity. The [2-/4-deck development PR](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/pull/3) is a separate draft and not part of v2.0.
