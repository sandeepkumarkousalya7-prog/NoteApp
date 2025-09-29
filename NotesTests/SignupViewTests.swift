import XCTest
import SwiftUI
@testable import YourAppModule

final class SignupViewTests: XCTestCase {

    func testSignupView_BuildsSuccessfully() {
        let view = SignupView()
            .environmentObject(NavRouter()) // inject dummy NavRouter
            .environmentObject(AppRootManager()) // inject dummy AppRootManager

        XCTAssertNotNil(view.body, "SignupView should build successfully.")
    }
}
