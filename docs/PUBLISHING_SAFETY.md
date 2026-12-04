# Publishing safety: privacy, supply chain, and licensing

**Publication update (December 4, 2026):** [v2.0 was published](https://github.com/fizzy2clou/Traktor-Kontrol-X1-MK3-Midi-HID-Bridge-for-Djay-Pro-MacOS-/releases/tag/v2.0) with binary and source ZIP attachments. The pre-release instructions below are historical audit guidance and are **not** confirmation that these exact published ZIPs have been independently reaudited in this documentation update.

**Status:** preliminary review, not a clearance certificate. The v2.0 portable kit and its embedded source archive were scanned for common secret and private path patterns. No obvious embedded user-home paths, personal usernames, passwords or API tokens were found in the reviewed **text** files. This does **not** cover the Mac-generated compiled release ZIP, compiled binary strings, executable metadata, signing identity, extended attributes, or future MIDI mapping.

## Before making a release public

1. Create the compiled release ZIP on the Mac using `PACKAGE_VERIFIED_APP.command`. Inspect the **actual generated ZIP** before uploading; the portable kit alone is not the complete binary release.
2. Review its filename list and the readable content of scripts, source, configurations and mapping for full names, email addresses, usernames, `/Users/<name>` paths, tokens, credentials, IPs, custom URLs, controller serial numbers, recording directories, and private track library paths.
3. Examine binary string tables, app `Info.plist`, signing details, generated logs, ZIP entries, and macOS resource metadata. Do not assume ad-hoc signing removes embedded debug paths.
4. Never include `~/Library/Logs/X1-djay-Bridge/`, `~/Library/Caches/X1WaveformV14/`, saved AX tree dumps, OSC packet logs, System One traffic (`traffic.ndjson`), protobuf capture files, waveform recordings, local DJ playlists or track metadata.
5. Keep temporary build folders, Cargo `target/`, Swift `.build/`, vendored caches, `.DS_Store`, `__MACOSX/`, backup copies, `.env`, API keys and local app configurations out of the Git repository.
6. Validate the installer and permission flow on a **second Mac**. App is ad-hoc signed, not notarized; make that clear in the release notes.
7. Choose an explicit license for the project's **original** code, with the copyright holder's approval. The repository now contains a root [MIT license](../LICENSE) for original contributions. The combined Rust bridge also has GPL-related obligations from Encdr; see [licensing](LICENSING.md).
8. Preserve full upstream notices for third-party code. The System One decoder builds on [Kyle Awayan's djay-pro-bridge](https://github.com/kyleawayan/djay-pro-bridge), **MIT License, copyright © 2026 Kyle Awayan**. Include the MIT copyright and permission notice in any redistributed source/binary package containing a substantial portion.
9. Review `vendor/encdr` and all other bundled dependencies for provenance and redistribution terms. Avoid publishing proprietary ROMs, device firmware, private app assets or reverse-engineered protected code.
10. Review the djay Pro 6 MIDI mapping before publishing: it may contain local metadata or names. Test the pre-trigger behavior and mapping installation separately.

## Existing public Git author identity

Git commit author and committer **email addresses are recorded in the existing public repository history**. If personal email exposure is unwanted, configure a GitHub `noreply` identity for **future** commits. Removing email from existing history requires an intentional history rewrite and may not erase copies already cached or forked. The repository's existing commit history was not modified in this documentation update.

## Useful commands to run locally on the *generated* release ZIP

```bash
unzip -Z1 ~/Downloads/X1_djay_Bridge_v2.0_Apple_Silicon_Release.zip | less
codesign -dv --verbose=4 "$HOME/Applications/X1 djay Bridge v2.0.app" 2>&1
find "$HOME/Applications/X1 djay Bridge v2.0.app" -type f -perm -111 -print
```

Inspect anything suspicious manually. Avoid publishing unredacted scan reports if they reveal paths or identifiers.

The application sends OSC locally. The System One virtual MIDI interface is a local CoreMIDI integration, not an internet-based telemetry service. Network access for build dependency fetches is different from runtime OSC.


## Uploaded compiled v2.0 release archive — preliminary binary audit (2026-12-03)

The uploaded `X1_djay_Bridge_v2.0_Apple_Silicon_Release.zip` was inspected (75 ZIP entries, approximately 17.8 MB uncompressed). Scanning archive members for obvious credentials, plaintext emails and private keys did not reveal matches. The embedded source rebuild ZIP was also checked for home-directory strings, emails and common GitHub token prefixes; no matches were found.

**Privacy issue detected:** the compiled `runtime/x1mk3-djay-bridge` and `runtime/waveform/SystemOneHeadless` executables embed **absolute paths under the build user's `/Users/...` home directory** and local temporary build folders. Some occur in Rust dependency paths; others occur in Swift compilation debug/build information. **Do not upload that binary release as-is if the build username is private.** Use reproducible builds with debug-prefix path remapping and suitable stripping, then inspect the rebuilt binaries again; verify functionality after stripping. Avoid crude binary string replacement in signed binaries.

The ZIP also contains `__MACOSX/` and AppleDouble `._` metadata files; create a clean distribution ZIP without them. No source-data ZIP members should contain logs or private captured MIDI/SysEx traffic. Review app signatures and bundled third-party attribution separately; this preliminary scan does **not** certify the binaries as free of secrets.
