# v2.0 public release checklist

The developer reports the integrated v2.0 app **builds and works on the development Apple Silicon Mac**. This is not the same as a completed public release.

- [x] Rust release build and center-waveform unit tests passed locally.
- [x] Headless System One Swift receiver compiled on the developer Mac.
- [x] Developer confirmed end-to-end application behavior.
- [ ] Generate compiled release ZIP from **verified v2.0 app**, not from a source-only ZIP.
- [ ] Audit **that exact generated ZIP** for personal information, logs, binary strings, signing metadata and unwanted caches.
- [ ] Choose and publish project's original source code license.
- [ ] Include third-party copyright/MIT notices (Kyle Awayan, 2026) and check `vendor/encdr`/all other dependencies.
- [ ] Receive and inspect final djay Pro 6 `.djayMidiMapping` with pre-trigger actions.
- [ ] Verify mapping installation, both decks, both banks, Sync on/off, play, hotcues, loops, Neural Mix acapella/instrumental, pre-trigger configuration and lighting.
- [ ] Test the generated installer **on a second Apple Silicon Mac**; confirm permissions/Gatekeeper instructions without globally disabling macOS safeguards.
- [ ] Ensure only intended source, mapping, docs, and release binaries are published; no logs/cache/build outputs.
- [ ] Publish v2.0 GitHub release asset, checksums, installation requirements, known limitations and upstream notices.
- [ ] After release asset exists, update README's v2.0 download link and publication status.

**Runtime safety warning:** System One Connect may unload both djay decks or change audio routing. Connect only before loading tracks, not during a performance.
