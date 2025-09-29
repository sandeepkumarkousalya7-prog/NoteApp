//
//  SignupView.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import SwiftUI

struct SignupView: View {
    
    @EnvironmentObject var nvrouter: NavRouter
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject var signupVM: SignupViewModel = SignupViewModel()
    @State private var isSecured: Bool = true

    var body: some View {
        VStack(spacing: 20) {
            txtFieldsView
            passwordView
            btnView
        }
        .navigationTitle("Signup")
        .navigationBarBackButtonHidden()
        .padding()
        .frame(height: AppConstants.screenHeight)
        .background(Color(.app).opacity(0.2))
    }
}

extension SignupView {
    var txtFieldsView: some View {
        VStack {
            TextField("Name", text: $signupVM.name)
                .textFieldStyle(DefaultTextFieldStyle())
            Divider()
            
            TextField("Mobile", text: $signupVM.mobile)
                .keyboardType(.numberPad)
                .textFieldStyle(DefaultTextFieldStyle())
            Divider()
            
            TextField("Email", text: $signupVM.email)
                .keyboardType(.emailAddress)
                .textFieldStyle(DefaultTextFieldStyle())
            Divider()
        }
    }
    
    var passwordView: some View {
        VStack {
            HStack {
                
                if isSecured {
                    SecureField("Password", text: $signupVM.password)
                        .textFieldStyle(DefaultTextFieldStyle())
                } else {
                    TextField("Password", text: $signupVM.password)
                        .textFieldStyle(DefaultTextFieldStyle())
                }
                
                Button {
                    isSecured.toggle()
                } label: {
                    Image(systemName: isSecured ? "eye.slash" : "eye")
                        .foregroundColor(.black).opacity(0.4)
                }
                
                Button {
                    GlobalUtility.shared.showToast(title: "Password", message: "Password should be minimum 8 and maximum 15 characters, it should not contain your name, the first character should be lowercase, must contain at least 2 uppercase characters, 2 digits and 1 special character.", theme: .info)
                } label: {
                    Image(systemName: "info.circle")
                        .foregroundStyle(.black).opacity(0.4)
                }
                
            }
            Divider()
        }
    }
    
    var btnView: some View {
        VStack {
            Button("Signup") {
                if signupVM.validate() {
                    nvrouter.pop()
                }
            }
            .buttonStyle(.borderedProminent)
            
            Button(action: {
                nvrouter.pop()
            }) {
                Text("Already have an account? Log in")
                    .foregroundColor(.blue)
                    .padding(.top)
            }
        }
    }
}

#Preview {
    SignupView()
}
