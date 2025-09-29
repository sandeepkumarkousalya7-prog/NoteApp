import XCTest
@testable import YourAppModule // Replace with your actual module name

final class SignupViewModelTests: XCTestCase {
    
    var viewModel: SignupViewModel!
    
    override func setUp() {
        super.setUp()
        viewModel = SignupViewModel()
    }

    override func tearDown() {
        viewModel = nil
        super.tearDown()
    }

    func testEmptyFields_ShouldFailValidation() {
        viewModel.name = ""
        viewModel.mobile = ""
        viewModel.email = ""
        viewModel.password = ""

        let isValid = viewModel.validate()
        XCTAssertFalse(isValid, "Validation should fail when fields are empty.")
    }

    func testInvalidName_ShouldFailValidation() {
        viewModel.name = "Ab" // Too short
        viewModel.mobile = "9876543210"
        viewModel.email = "test@example.com"
        viewModel.password = "abCDE12@#"

        let isValid = viewModel.validate()
        XCTAssertFalse(isValid, "Validation should fail with invalid name.")
    }

    func testInvalidMobile_ShouldFailValidation() {
        viewModel.name = "Test User"
        viewModel.mobile = "123" // Invalid
        viewModel.email = "test@example.com"
        viewModel.password = "abCDE12@#"

        let isValid = viewModel.validate()
        XCTAssertFalse(isValid, "Validation should fail with invalid mobile number.")
    }

    func testInvalidEmail_ShouldFailValidation() {
        viewModel.name = "Test User"
        viewModel.mobile = "9876543210"
        viewModel.email = "invalidemail"
        viewModel.password = "abCDE12@#"

        let isValid = viewModel.val
