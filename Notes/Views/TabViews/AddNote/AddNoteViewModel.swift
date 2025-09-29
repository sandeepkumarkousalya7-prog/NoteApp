import Combine
import SwiftMessages

class AddNoteViewModel: ObservableObject {
    
    @Published var userIdentifier = ""
    @Published var password = ""
    
    func validate() -> Bool {
        
        guard !self.userIdentifier.isEmpty, !self.password.isEmpty else {
            
            self.showToastMessage(title: "Error", message: "Fields cannot be empty", theme: .warning)
            return false
        }
        
        
        if let _ = UserManager.shared.getUser(identifier: self.userIdentifier) {
            let isPasswordCorrect = KeychainHelper.shared.readPassword(for: self.userIdentifier) == self.password
            if isPasswordCorrect {
                self.showToastMessage(title: "Success", message: "Successfully loged in", theme: .success)
                return true
            } else {
                self.showToastMessage(title: "Failed", message: "Invalid credentials", theme: .error)
                return false
            }
        } else {
            self.showToastMessage(title: "Failed", message: "User not found", theme: .error)
            return false
        }
    }
    
    func showToastMessage(title: String, message: String, theme: Theme) {
        Task {
            await GlobalUtility.shared.showToast(title: title, message: message, theme: theme)
        }
    }
}
