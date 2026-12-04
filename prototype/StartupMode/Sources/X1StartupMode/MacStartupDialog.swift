#if os(macOS)
import AppKit

/// Call synchronously from applicationDidFinishLaunching, before any workers start.
/// The only output is the user's explicit choice; this code starts no processes.
@MainActor
public enum MacStartupDialog {
    public static func chooseMode() -> OperatingMode? {
        let alert = NSAlert()
        alert.messageText = "Start X1 djay Bridge"
        alert.informativeText = "Choose your setup before the controllers or waveform receiver start.\n\n2 Decks: one X1, Decks 1–2, optional manual waveforms.\n4 Decks: up to two X1 controllers, Decks 1–4, no waveforms."
        alert.alertStyle = .informational
        alert.addButton(withTitle: "2 Decks")
        alert.addButton(withTitle: "4 Decks")
        alert.addButton(withTitle: "Quit")
        NSApp.activate(ignoringOtherApps: true)
        switch alert.runModal() {
        case .alertFirstButtonReturn: return .twoDecks
        case .alertSecondButtonReturn: return .fourDecks
        default: return nil
        }
    }
}
#endif
