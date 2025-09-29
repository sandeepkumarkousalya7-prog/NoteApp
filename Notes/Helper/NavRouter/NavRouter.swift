//
//  AnyScreen.swift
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
    
    @Published var eventRoutes = NavigationPath()
    @Published var couponRoutes = NavigationPath()
    @Published var homeRoutes = NavigationPath()
    @Published var rewardRoutes = NavigationPath()
    @Published var accountRoutes = NavigationPath()
    @Published var authRoutes = NavigationPath()
    
    func push(_ screen: AnyScreen) {
        switch selectedTab {
        case .event:
            debugPrint("Added event")
            eventRoutes.append(screen)
        case .coupon:
            debugPrint("Added coupon")
            couponRoutes.append(screen)
        case .home:
            debugPrint("Added Home")
            homeRoutes.append(screen)
        case .rewards:
            debugPrint("Added Rewards")
            rewardRoutes.append(screen)
        case .account:
            debugPrint("Added Account")
            accountRoutes.append(screen)
        case .none:
            debugPrint("Auth screen")
            authRoutes.append(screen)
        }
    }
    
    func pop() {
        switch selectedTab {
        case .event:
            if !eventRoutes.isEmpty { eventRoutes.removeLast() }
        case .coupon:
            if !couponRoutes.isEmpty { couponRoutes.removeLast() }
        case .home:
            if !homeRoutes.isEmpty { homeRoutes.removeLast() }
        case .rewards:
            if !rewardRoutes.isEmpty { rewardRoutes.removeLast() }
        case .account:
            if !accountRoutes.isEmpty { accountRoutes.removeLast() }
        case .none:
            if !authRoutes.isEmpty { authRoutes.removeLast() }
        }
    }
    
    func resetToRoot() {
        switch selectedTab {
        case .event:
            eventRoutes = NavigationPath()
        case .coupon:
            couponRoutes = NavigationPath()
        case .home:
            homeRoutes = NavigationPath()
        case .rewards:
            rewardRoutes = NavigationPath()
        case .account:
            accountRoutes = NavigationPath()
        case .none:
            authRoutes = NavigationPath()
        }
    }
}
*¯Jh–Lb/8F.ñ‘ìny–7h›Ú„∆