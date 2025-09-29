import SwiftUI

struct SignupView: View {
    @State private var name = ""
    @State private var mobile = ""
    @State private var email = ""
    @State private var password = ""
    @State private var signupMessage = ""

    var body: some View {
        VStack(spacing: 20) {
            TextField("Name", text: $name)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            TextField("Mobile", text: $mobile)
                .keyboardType(.numberPad)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            TextField("Email", text: $email)
                .keyboardType(.emailAddress)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            SecureField("Password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            Button("Signup") {
                if !Validator.isValidName(name) {
                    signupMessage = "Name must be 4-25 characters"
                } else if !Validator.isValidMobile(mobile) {
                    signupMessage = "Invalid Indian mobile number"
                } else if !Validator.isValidEmail(email) {
                    signupMessage = "Invalid email"
                } else if !Validator.isValidPassword(password, name: name) {
                    signupMessage = "Invalid password"
                } else {
                    UserManager.shared.saveUser(name: name, mobile: mobile, email: email)
                    KeychainHelper.shared.savePassword(password, for: email)
                    signupMessage = "Signup successful!"
                }
            }

            Text(signupMessage)
                .foregroundColor(signupMessage.contains("successful") ? .green : .red)
        }
    }
}
