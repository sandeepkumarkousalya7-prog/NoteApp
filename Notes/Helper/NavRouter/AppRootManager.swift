//
//  AppRootManager.swift
//  Notes
//
//  Created by vikash kumar on 28/09/25.
//

import Foundation
import Combine


final class AppRootManager: ObservableObject {
    
    @Published var currentRoot: eAppRoots = .Splash
    private var cancellables = Set<AnyCancellable>()
    
    init() {
    }
    
    enum eAppRoots: String {
        case Auth = "auth"
        case MainTab = "maintab"
        case Splash = "splash"
    }
}
