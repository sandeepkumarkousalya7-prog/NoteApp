//
//  Tab.swift
//  Notes
//
//  Created by vikash kumar on 28/09/25.
//


import Foundation
import SwiftUI

enum Tab: Int, Identifiable, CaseIterable, Comparable {
    
    static func < (lhs: Tab, rhs: Tab) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
    case home
    
    internal var id: Int { rawValue }
    
    var icon: String  {
        switch self {
        case .home:
            return "home"
        }
    }
    
    var title: String {
        switch self {
        case .home:
            return "Home"
        }
    }
}
