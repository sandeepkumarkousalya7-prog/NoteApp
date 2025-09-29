//
//  ContentView.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import SwiftUI

struct AuthView: View {
    
    
    @EnvironmentObject var nvrouter: NavRouter
    @EnvironmentObject var appRootManager: AppRootManager
    @State private var isLogin = true

    var body: some View {
        NavigationView {
            VStack {
//                if isLogin {
                    LoginView()
//                } else {
//                    SignupView()
//                }

                Button(action: {
                    
                    nvrouter.push(AnyScreen(SignupView()))
                    
//                    isLogin.toggle()
                }) {
                    Text(isLogin ? "Don't have an account? Sign up" : "Already have an account? Log in")
                        .foregroundColor(.blue)
                        .padding(.top)
                }
            }
            .padding()
        }
    }
}

#Preview {
    AuthView()
}
