//
//  Item.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
