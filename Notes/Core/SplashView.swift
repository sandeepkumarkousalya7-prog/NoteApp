//
//  SplashView.swift
//  Notes
//
//  Created by vikash kumar on 28/09/25.
//



import SwiftUI

struct SplashView: View {
    
    @StateObject private var router = NavRouter()
    @StateObject private var appRootManager: AppRootManager = AppRootManager()
    
    var body: some View {
        VStack {
            switch appRootManager.currentRoot {

            case .Auth:
                NavigationStack(path: $router.authRoutes) {
                    AuthView()
                        .onAppear {
                            router.selectedTab = nil
                            router.resetToRoot()
                        }
                        .navigationDestination(for: AnyScreen.self) { screen in
                            screen.build()
                        }
                }
                
            case .MainTab:
                MainTabbedView()
                    .onAppear {
                        router.selectedTab = .home
                    }
                
            case .Splash:
                splashImageLogoView
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
        .environmentObject(router)
        .environmentObject(appRootManager)
        .onAppear {
            
        }
    }
}

#Preview {
    SplashView()
}

extension SplashView {
    private var splashImageLogoView: some View {
        ZStack(alignment: .center) {
            Image(.splash)
                .resizable()
                .ignoresSafeArea().aspectRatio(contentMode: .fill)
        }
        .ignoresSafeArea()
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                if let _ = UserDefaultsManager.shared.getUser() {
                    appRootManager.currentRoot = .MainTab
                } else {
                    appRootManager.currentRoot = .Auth
                }
            }
        }
    }
}



