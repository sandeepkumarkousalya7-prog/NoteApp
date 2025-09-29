//
//  SignupViewModel.swift
//  Notes
//
//  Created by vikash kumar on 29/09/25.
//



import Combine
import SwiftMessages

class SignupViewModel: ObservableObject {
    
    @Published var name = ""
    @Published var mobile = ""
    @Published var email = ""
    @Published var password = ""
    
    func validate() -> Bool {
        
        guard !self.name.isEmpty, !self.mobile.isEmpty, !self.email.isEmpty, !self.password.isEmpty else {
            
            self.showToastMessage(title: "Error", message: "Fields cannot be empty", theme: .warning)
            return false
        }
        
        
        if !Validator.isValidName(name) {
            self.showToastMessage(title: "Warning", message: "Name must be in between 4-25 characters", theme: .warning)
            return false
        } else if !Validator.isValidMobile(mobile) {
            self.showToastMessage(title: "Warning", message: "Invalid Indian mobile number", theme: .warning)
            return false
        } else if !Validator.isValidEmail(email) {
            self.showToastMessage(title: "Warning", message: "Invalid email", theme: .warning)
            return false
        } else if !Validator.isValidPassword(password, name: name) {
            self.showToastMessage(title: "Password", message: "Password should be minimum 8 and maximum 15 characters, it should not contain your name, the first character should be lowercase, must contain at least 2 uppercase characters, 2 digits and 1 special character.", theme: .info)
            return false
        } else {
            if UserDefaultsManager.shared.saveUser(name: name, mobile: mobile, email: email) {
                KeychainHelper.shared.savePassword(password, email: email, phone: mobile)
                self.showToastMessage(title: "Success", message: "Successfully registered", theme: .success)
                return true
            }
        }
        return false
    }
    
    func showToastMessage(title: String, message: String, theme: Theme) {
        Task {
            await GlobalUtility.shared.showToast(title: title, message: message, theme: theme)
        }
    }
}
