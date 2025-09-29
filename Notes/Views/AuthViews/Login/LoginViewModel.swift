//
//  LoginViewModel.swift
//  Notes
//
//  Created by vikash kumar on 29/09/25.
//

import Combine
import SwiftMessages

class LoginViewModel: ObservableObject {
    
    @Published var userIdentifier = ""
    @Published var password = ""
    
    func validate() -> Bool {
        
        guard !self.userIdentifier.isEmpty, !self.password.isEmpty else {
            
            self.showToastMessage(title: "Error", message: "Fields cannot be empty", theme: .warning)
            return false
        }
        
        
        if let _ = UserDefaultsManager.shared.getUser() {
            let isPasswordCorrect = KeychainHelper.shared.getPassword(for: self.userIdentifier) == self.password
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
