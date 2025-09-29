//
//  UserDefaultsManager.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import Foundation

struct User: Codable {
    let name: String
    let mobile: String
    let email: String
}

class UserDefaultsManager {
    static let shared = UserDefaultsManager()
    private let key = "User"

    func saveUser(name: String, mobile: String, email: String) -> Bool {
        var user = User(name: name, mobile: mobile, email: email)
        
        do {
            let data = try JSONEncoder().encode(user)
            UserDefaults.standard.set(data, forKey: key)
            return true
        } catch {
            print("Encoding error: \(error.localizedDescription)")
            Task {
                await GlobalUtility.shared.showToast(title: "Error", message: error.localizedDescription, theme: .error)
            }
            return false
        }
    }

    func getUser() -> User? {
        if let data = UserDefaults.standard.data(forKey: key),
           let user = try? JSONDecoder().decode(User.self, from: data) {
            return user
        }
        return nil
    }
    
    // MARK: - Delete User
    func deleteUser() {
        UserDefaults.standard.removeObject(forKey: key)
    }
}
