import XCTest
import SwiftUI
@testable import SharedUI

final class ThemeTests: XCTestCase {

    func test_appColors_existInModuleBundle() {
        // Given
        let colors = [
            ("Primary", AppColors.primary),
            ("Secondary", AppColors.secondary),
            ("Background", AppColors.background),
            ("Text", AppColors.text)
        ]

        // Then
        for (name, color) in colors {
            #if canImport(UIKit)
            XCTAssertNotNil(UIColor(color), "\(name) should resolve from .module bundle.")
            #endif
        }
    }

    func test_appFonts_renderWithoutCrash() {
        // Given
        let sut = VStack {
            Text("Heading").font(AppFonts.heading)
            Text("Body").font(AppFonts.body)
            Text("Caption").font(AppFonts.caption)
        }

        // When
        let host = UIHostingController(rootView: sut)
        host.loadViewIfNeeded()

        // Then
        XCTAssertNotNil(host.view, "AppFonts should render in a Text without causing layout issues.")
    }

    func test_appSpacing_valuesAreConsistent() {
        XCTAssertEqual(AppSpacing.sm, 8, "AppSpacing.sm should equal 8.")
        XCTAssertTrue(AppSpacing.xl > AppSpacing.sm, "Larger spacings should have greater numeric values.")
    }
}
