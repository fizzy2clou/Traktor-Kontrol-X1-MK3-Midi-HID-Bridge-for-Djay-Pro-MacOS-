# djay Pro 6 MIDI mapping — pending final export

The updated `.djayMidiMapping` for **djay Pro 6.0** is **not yet included in this repository**. The developer plans to supply the new export; do not substitute an older two-bank mapping and label it v2.0-compatible without testing.

## Intended actions to document and verify

- **Pre-triggering:** loops, hotcues and play.
- **Neural Mix:** acapella and instrumental actions, including pre-trigger mapping where supported by the exported file.
- **Bank mapping:** confirm each physical control, deck, bank, MIDI channel, control type, value, LED feedback and any modifier conditions from the actual export.
- **Settings:** record any required djay Pro 6 *MIDI Devices → Phrase Triggers* settings, modifier behavior and conflicts with ordinary hotcue/loop/transport actions.

The available djay documentation describes pre-triggering as scheduling an action for the end of a section or loop and identifies controller Shift combinations under Phrase Triggers. **Exact X1 control-to-action assignments cannot be stated until the real mapping is inspected.**

See [djay Pro 6 MIDI mapping documentation](https://help.algoriddim.com/user-manual/djay-pro-mac/hardware/midi-mapping/mapping) and [mapping sharing instructions](https://help.algoriddim.com/user-manual/djay-pro-mac/hardware/midi-mapping/sharing).

## When the mapping file arrives

1. Inspect the mapping as data: ensure no usernames, full names, secrets, private library paths or personal references appear in internal labels and metadata.
2. Produce a row-by-row mapping table from the actual exported actions, modifiers, channels, banks and destinations; mark unconfirmed behaviors explicitly.
3. Test import into djay Pro 6, then loop/hotcue/play pre-triggering and both Neural Mix actions on each deck; verify normal behavior remains intact without modifiers.
4. Add the reviewed mapping under `mappings/` and update the v2.0 release notes and installation guide.

Until then, this document is a **placeholder, not an assertion that the new pre-trigger mapping has shipped**.
