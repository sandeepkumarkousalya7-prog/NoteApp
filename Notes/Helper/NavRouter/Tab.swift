import Foundation
import SwiftUI

enum Tab: Int, Identifiable, CaseIterable, Comparable {
    
    static func < (lhs: Tab, rhs: Tab) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
    case event, coupon, home, rewards, account
    
    internal var id: Int { rawValue }
    
    var icon: String  {
        switch self {
        case .event:
            return "event"
        case .coupon:
            return "coupon"
        case .home:
            return "home"
        case .rewards:
            return "rewards"
        case .account:
            return "account"
        }
    }
    
    var title: String {
        switch self {
        case .event:
            return "Events"
        case .coupon:
            return "Coupons"
        case .home:
            return ""
        case .rewards:
            return "Rewards"
        case .account:
            return "Account"
        }
    }
}
