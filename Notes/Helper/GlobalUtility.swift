//
//  GlobalUtility.swift
//  Notes
//
//  Created by vikash kumar on 29/09/25.
//

import SwiftMessages

class GlobalUtility {
    static let shared = GlobalUtility()
    
    @MainActor func showToast(title: String, message: String, theme: Theme) {
        // Create a MessageView (UIKit-based)
        let messageView = MessageView.viewFromNib(layout: .cardView)
        messageView.configureTheme(theme)
        messageView.configureDropShadow()
        messageView.configureContent(title: title, body: message)
        messageView.button?.isHidden = true
        
        var config = SwiftMessages.defaultConfig
        config.presentationStyle = .top
        // (other config as needed)
        
        SwiftMessages.show(config: config, view: messageView)
    }
}
