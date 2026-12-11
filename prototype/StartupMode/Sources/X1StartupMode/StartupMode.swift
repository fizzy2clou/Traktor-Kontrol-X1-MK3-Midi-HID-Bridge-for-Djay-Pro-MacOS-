import Foundation

/// Chosen explicitly at startup; never derived from djay's accessibility tree.
public enum OperatingMode: String, Equatable, Sendable {
    case twoDecks
    case fourDecks
}

public enum ControllerSide: String, Equatable, Sendable {
    case a
    case b
}

public struct DeckPair: Equatable, Sendable {
    public let left: Int
    public let right: Int
    public init(_ left: Int, _ right: Int) {
        self.left = left
        self.right = right
    }
}

public enum StartupModeError: Error, Equatable {
    case modeNotSelected
    case modeAlreadySelected
    case invalidControllerSelection
    case waveformsForbiddenInFourDeckMode
}

/// Pure policy object. No HID/MIDI/OSC/AX/System One process may start
/// until choose(_:) completes successfully.
public struct StartupModeGate {
    public private(set) var selectedMode: OperatingMode?

    public init() {}

    public mutating func choose(_ mode: OperatingMode) throws {
        guard selectedMode == nil else { throw StartupModeError.modeAlreadySelected }
        selectedMode = mode
    }

    public func plan(onlyController: ControllerSide? = nil) throws -> StartupPlan {
        guard let mode = selectedMode else { throw StartupModeError.modeNotSelected }
        switch mode {
        case .twoDecks:
            guard onlyController == nil || onlyController == .a else {
                throw StartupModeError.invalidControllerSelection
            }
            return StartupPlan(mode: mode, assignments: [.a: DeckPair(1, 2)],
                               axDecks: [1, 2], waveformsAllowed: true)
        case .fourDecks:
            let assignments: [ControllerSide: DeckPair]
            switch onlyController {
            case .a?: assignments = [.a: DeckPair(1, 2)]
            case .b?: assignments = [.b: DeckPair(3, 4)]
            case nil: assignments = [.a: DeckPair(1, 2), .b: DeckPair(3, 4)]
            }
            return StartupPlan(mode: mode, assignments: assignments,
                               axDecks: [1, 2, 3, 4], waveformsAllowed: false)
        }
    }
}

public struct StartupPlan: Equatable, Sendable {
    public let mode: OperatingMode
    public let assignments: [ControllerSide: DeckPair]
    public let axDecks: [Int]
    public let waveformsAllowed: Bool

    public var showWaveformMenu: Bool { waveformsAllowed }
    public var showWaveformZoom: Bool { waveformsAllowed }

    /// All System One helper entrypoints must call this before making endpoints
    /// or launching a helper. This gate MUST also be enforced by the supervisor.
    public func requireSystemOnePermission() throws {
        guard waveformsAllowed else {
            throw StartupModeError.waveformsForbiddenInFourDeckMode
        }
    }

    /// No auto-connect even in two-deck mode.
    public var autoConnectSystemOne: Bool { false }
}
