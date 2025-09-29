//
//  AuthView.swift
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
                LoginView()

                Button(action: {
                    nvrouter.push(AnyScreen(SignupView()))
                }) {
                    Text("Don't have an account? Sign up")
                        .foregroundColor(.blue)
                        .padding(.top)
                }
            }
            .padding()
            .frame(height: AppConstants.screenHeight)
            .background(Color(.app).opacity(0.2))
        }
    }
}

#Preview {
    AuthView()
}
