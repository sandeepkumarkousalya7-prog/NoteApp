//
//  SignupViewTests.swift
//  Notes
//
//  Created by vikash kumar on 29/09/25.
//


import XCTest
import SwiftUI
@testable import Notes

final class SignupViewTests: XCTestCase {

    func testSignupViewDoesNotCrashOnBuild() {
        XCTAssertNoThrow({
            _ = SignupView()
                .environmentObject(NavRouter())
                .environmentObject(AppRootManager())
        }())
    }
}
