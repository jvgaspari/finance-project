import XCTest
import SwiftUI
@testable import SharedUI

@MainActor
final class ExtensionsTests: XCTestCase {

    func test_softShadow_modifier_doesNotCrash() {
        // Given
        let sut = Text("Soft Shadow Test").softShadow()

        // When
        let host = UIHostingController(rootView: sut)
        host.loadViewIfNeeded()

        // Then
        XCTAssertNotNil(host.view, "softShadow() should apply safely without causing rendering errors.")
    }

    func test_colorHex_initializer_parsesValidValues() {
        // Given
        let validColors = ["#FF0000", "00FF00", "#0000FF"]

        // Then
        for hex in validColors {
            XCTAssertNotNil(Color(hex: hex), "Color(hex:) should initialize correctly for valid hex strings.")
        }
    }

    func test_colorHex_initializer_returnsNilForInvalidValues() {
        // Given
        let invalidColors = ["XYZ", "#12345", ""]

        // Then
        for hex in invalidColors {
            XCTAssertNil(Color(hex: hex), "Color(hex:) should return nil for invalid hex strings.")
        }
    }
}
