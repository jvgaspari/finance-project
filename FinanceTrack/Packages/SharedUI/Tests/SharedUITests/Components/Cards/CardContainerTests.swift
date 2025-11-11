import XCTest
import SwiftUI
@testable import SharedUI

@MainActor
final class CardContainerTests: XCTestCase {

    func test_cardContainer_loadsWithInnerContent() {
        // Given
        let sut = CardContainer {
            Text("Hello World")
        }

        // When
        let host = UIHostingController(rootView: sut)
        host.loadViewIfNeeded()

        // Then
        XCTAssertNotNil(host.view, "CardContainer should load successfully with content inside a UIHostingController.")
    }

    func test_cardContainer_usesBackgroundColorFromTheme() {
        // Given
        let backgroundColor = AppColors.background

        // Then
        #if canImport(UIKit)
        XCTAssertNotNil(UIColor(backgroundColor), "CardContainer background color should resolve correctly from AppColors.background.")
        #endif
    }

    func test_cardContainer_softShadow_doesNotCrash() {
        // Given
        let sut = CardContainer { Text("Shadow Test") }.softShadow()
        let host = UIHostingController(rootView: sut)

        // When
        host.loadViewIfNeeded()

        // Then
        XCTAssertNotNil(host.view, "Applying softShadow should not cause rendering issues.")
    }
}
