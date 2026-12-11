import XCTest
@testable import X1StartupMode

final class StartupModeTests: XCTestCase {
    func testNoHelpersMayStartBeforeSelection() {
        let gate = StartupModeGate()
        XCTAssertThrowsError(try gate.plan()) {
            XCTAssertEqual($0 as? StartupModeError, .modeNotSelected)
        }
    }

    func testTwoDecksKeepsManualWaveforms() throws {
        var gate = StartupModeGate()
        try gate.choose(.twoDecks)
        let plan = try gate.plan()
        XCTAssertEqual(plan.assignments[.a], DeckPair(1, 2))
        XCTAssertEqual(plan.axDecks, [1, 2])
        XCTAssertTrue(plan.showWaveformMenu)
        XCTAssertTrue(plan.showWaveformZoom)
        XCTAssertFalse(plan.autoConnectSystemOne)
        XCTAssertNoThrow(try plan.requireSystemOnePermission())
    }

    func testFourDecksForbidsSystemOneAtHelperBoundary() throws {
        var gate = StartupModeGate()
        try gate.choose(.fourDecks)
        let plan = try gate.plan()
        XCTAssertEqual(plan.assignments[.a], DeckPair(1, 2))
        XCTAssertEqual(plan.assignments[.b], DeckPair(3, 4))
        XCTAssertEqual(plan.axDecks, [1, 2, 3, 4])
        XCTAssertFalse(plan.showWaveformMenu)
        XCTAssertFalse(plan.showWaveformZoom)
        XCTAssertFalse(plan.autoConnectSystemOne)
        XCTAssertThrowsError(try plan.requireSystemOnePermission()) {
            XCTAssertEqual($0 as? StartupModeError, .waveformsForbiddenInFourDeckMode)
        }
    }

    func testOneControllerCanTestDecksThreeFour() throws {
        var gate = StartupModeGate()
        try gate.choose(.fourDecks)
        let plan = try gate.plan(onlyController: .b)
        XCTAssertEqual(plan.assignments, [.b: DeckPair(3, 4)])
        XCTAssertFalse(plan.waveformsAllowed)
    }

    func testChoiceCannotChangeDuringSession() throws {
        var gate = StartupModeGate()
        try gate.choose(.fourDecks)
        XCTAssertThrowsError(try gate.choose(.twoDecks)) {
            XCTAssertEqual($0 as? StartupModeError, .modeAlreadySelected)
        }
    }
}
