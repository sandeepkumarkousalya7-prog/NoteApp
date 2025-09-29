import SwiftUI

struct LoginView: View {
    @State private var identifier = ""
    @State private var password = ""
    @State private var loginMessage = ""

    var body: some View {
        VStack(spacing: 20) {
            TextField("Email or Mobile", text: $identifier)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            SecureField("Password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            Button("Login") {
                if let user = UserManager.shared.getUser(identifier: identifier) {
                    let isPasswordCorrect = KeychainHelper.shared.readPassword(for: identifier) == password
                    if isPasswordCorrect {
                        loginMessage = "Login successful!"
                    } else {
                        loginMessage = "Incorrect password"
                    }
                } else {
                    loginMessage = "User not found"
                }
            }

            Text(loginMessage)
                .foregroundColor(.red)
        }
    }
}
