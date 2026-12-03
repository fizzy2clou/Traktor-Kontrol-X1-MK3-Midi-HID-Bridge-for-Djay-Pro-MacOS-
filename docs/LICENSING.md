# Licensing and distribution

The project owner approved the following licensing structure on 2026-12-03:

- Original contributions owned by fizzy2clou: MIT (see root LICENSE).
- Vendored Encdr 0.9.5: GPL-3.0-or-later, as declared in its Cargo manifest. Upstream: https://github.com/RufusIbiza/Encdr.
- The Rust bridge linked with Encdr: distribute the combined work under GPL-3.0-or-later, preserving applicable MIT notices.
- Kyle Awayan's System One upstream code: retain its original MIT license and copyright notice. Other components retain their applicable licenses.

The root MIT grant covers only original contributions for which the project owner holds rights; it does not relicense third-party work.

## Before binary distribution

Supply complete corresponding source for the exact GPL-covered executable, including local Encdr changes and build/installation scripts, alongside the binary release. Include full GPL text and applicable upstream copyright, license and modification notices. Review locked Rust/Swift dependencies and redistributed assets. A cleaned base Rust source archive is not yet the complete corresponding v2.0 source: the rebuild kit overlays sources and applies additional patches. The app template also contains a precompiled accessibility helper whose source/build correspondence needs verification. Do not claim release clearance until these issues are resolved.

No binary release has been uploaded by this update.
