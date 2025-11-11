import XCTest
import SwiftUI
@testable import SharedUI

@MainActor
final class ButtonPrimaryTests: XCTestCase {

    func test_buttonPrimary_loadsInUIHostingController() {
        // Given
        let sut = ButtonPrimary(title: "Confirm") { }
        let host = UIHostingController(rootView: sut)

        // When
        host.loadViewIfNeeded()

        // Then
        XCTAssertNotNil(host.view, "ButtonPrimary should load correctly in a UIHostingController.")
    }

    func test_buttonPrimary_executesActionClosure() {
        // Given
        var wasTapped = false
        let sut = ButtonPrimary(title: "Tap") {
            wasTapped = true
        }

        // When
        // Indirectly trigger the closure using reflection (only for unit test verification)
        let mirror = Mirror(reflecting: sut)
        guard let action = mirror.children.first(where: { $0.label == "action" })?.value as? () -> Void else {
            XCTFail("Could not access action closure.")
            return
        }
        action()

        // Then
        XCTAssertTrue(wasTapped, "ButtonPrimary action closure should execute when triggered.")
    }

    func test_buttonPrimary_hasAccessibilityModifier() {
        // Given
        let sut = ButtonPrimary(title: "Confirm") { }

        // When
        let mirror = Mirror(reflecting: sut.body)
        let containsAccessibilityModifier = mirror.children.contains {
            String(describing: $0.value).contains("AccessibilityAttachmentModifier")
        }

        // Then
        XCTAssertTrue(containsAccessibilityModifier, "ButtonPrimary should apply an accessibility modifier.")
    }
}
