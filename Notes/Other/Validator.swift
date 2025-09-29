//
//  Validator.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import Foundation

struct Validator {
    static func isValidMobile(_ mobile: String) -> Bool {
        let mobileRegex = "^[6-9]\\d{9}$"
        return NSPredicate(format: "SELF MATCHES %@", mobileRegex).evaluate(with: mobile)
    }

    static func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "^[A-Z0-9a-z._%+-]{4,25}@[A-Za-z0-9.-]{4,25}\\.[A-Za-z]{2,}$"
        return NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
    }

    static func isValidName(_ name: String) -> Bool {
        return name.count >= 4 && name.count <= 25
    }

    static func isValidPassword(_ password: String, name: String) -> Bool {
        guard password.count >= 8, password.count <= 15 else { return false }
        guard password.first?.isLowercase == true else { return false }

        let uppercaseCount = password.filter { $0.isUppercase }.count
        let digitCount = password.filter { $0.isNumber }.count
        let specialCharSet = CharacterSet(charactersIn: "!@#$%^&*()-_=+{}[]|:;<>,.?/~`")
        let specialCharCount = password.unicodeScalars.filter { specialCharSet.contains($0) }.count

        guard uppercaseCount >= 2, digitCount >= 2, specialCharCount >= 1 else { return false }

        return !password.lowercased().contains(name.lowercased())
    }
}
