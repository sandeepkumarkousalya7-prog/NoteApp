//
//  LoginView.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import SwiftUI

struct LoginView: View {
    
    @EnvironmentObject var nvrouter: NavRouter
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject var loginVM: LoginViewModel = LoginViewModel()
    @State private var isSecured: Bool = true


    var body: some View {
        VStack(spacing: 20) {
            txtFieldView
            passwordView
            btnView           
        }
        .navigationTitle("Login")
    }
}

extension LoginView {
    var txtFieldView: some View {
        VStack {
            TextField("Email or Mobile", text: $loginVM.userIdentifier)
                .textFieldStyle(DefaultTextFieldStyle())
            Divider()
        }
    }
    
    var passwordView: some View {
        VStack {
            HStack {
                if isSecured {
                    SecureField("Password", text: $loginVM.password)
                        .textFieldStyle(DefaultTextFieldStyle())
                } else {
                    TextField("Password", text: $loginVM.password)
                        .textFieldStyle(DefaultTextFieldStyle())
                }
                Button {
                    isSecured.toggle()
                } label: {
                    Image(systemName: isSecured ? "eye.slash" : "eye")
                        .foregroundColor(.black).opacity(0.4)
                }
            }
            Divider()
        }
    }
    
    var btnView: some View {
        Button("Login") {
            if loginVM.validate() {
                appRootManager.currentRoot = .MainTab
            }
        }
        .buttonStyle(.borderedProminent)
    }
}

#Preview {
    LoginView()
}
