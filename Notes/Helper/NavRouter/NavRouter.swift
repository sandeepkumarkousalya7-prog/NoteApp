//
//  NavRouter.swift
//  Notes
//
//  Created by vikash kumar on 28/09/25.
//


import Foundation
import SwiftUI

struct AnyScreen: Hashable {
    private let id: UUID = UUID()
    private let viewBuilder: () -> AnyView

    init<V: View>(_ view: V) {
        self.viewBuilder = { AnyView(view) }
    }

    func build() -> AnyView {
        viewBuilder()
    }

    static func == (lhs: AnyScreen, rhs: AnyScreen) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}


final class NavRouter: ObservableObject {
    
    @Published var selectedTab: Tab? = nil
    
    @Published var homeRoutes = NavigationPath()
    @Published var addNoteRoutes = NavigationPath()
    @Published var authRoutes = NavigationPath()
    
    func push(_ screen: AnyScreen) {
        switch selectedTab {
        
        case .home:
            debugPrint("Added Home")
            homeRoutes.append(screen)
        case .none:
            debugPrint("Auth screen")
            authRoutes.append(screen)
        }
    }
    
    func pop() {
        switch selectedTab {
        case .home:
            if !homeRoutes.isEmpty { homeRoutes.removeLast() }
        case .none:
            if !authRoutes.isEmpty { authRoutes.removeLast() }
        }
    }
    
    func resetToRoot() {
        switch selectedTab {
        case .home:
            homeRoutes = NavigationPath()
        case .none:
            authRoutes = NavigationPath()
        }
    }
}
