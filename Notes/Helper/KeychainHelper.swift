//
//  KeychainHelper.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import Foundation
import Security

class KeychainHelper {
    static let shared = KeychainHelper()

    func savePassword(_ password: String, email: String, phone: String) {
        let data = Data(password.utf8)
        
        // Save under email
        let emailQuery = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: email,
            kSecValueData: data
        ] as CFDictionary
        SecItemDelete(emailQuery)
        SecItemAdd(emailQuery, nil)

        // Save under phone
        let phoneQuery = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: phone,
            kSecValueData: data
        ] as CFDictionary
        SecItemDelete(phoneQuery)
        SecItemAdd(phoneQuery, nil)
    }


    func getPassword(for identifier: String) -> String? {
        let query = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: identifier,
            kSecReturnData: true,
            kSecMatchLimit: kSecMatchLimitOne
        ] as CFDictionary

        var result: AnyObject?
        let status = SecItemCopyMatching(query, &result)

        if status == errSecSuccess, let data = result as? Data {
            return String(decoding: data, as: UTF8.self)
        } else {
            print("Keychain error: \(status)")
            return nil
        }
    }
}
