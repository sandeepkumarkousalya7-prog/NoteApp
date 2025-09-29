//
//  MainTabbedView.swift
//  Notes
//
//  Created by vikash kumar on 28/09/25.
//



import SwiftUI

struct MainTabbedView: View {
    
    @EnvironmentObject var nvrouter: NavRouter
    @EnvironmentObject var appRootManager: AppRootManager
    
    @State var currentTab = 0
    @State var isTabBarHidden: Bool = false
    
    var body: some View {
        ZStack {
            TabView(selection: $currentTab) {
                NavigationStack(path: $nvrouter.homeRoutes) {
                    HomeView()
                        .navigationDestination(for: AnyScreen.self) { screen in
                            screen.build()
                        }
                }
                .tag(0)
            }
        }
    }
}

extension MainTabbedView {
    var shouldShowTabBar: Bool {
        switch Tab(rawValue: currentTab) ?? .home {
            
        case .home:
            return nvrouter.homeRoutes.isEmpty
        }
    }
}

#Preview {
    MainTabbedView()
        .environmentObject(NavRouter())
}
