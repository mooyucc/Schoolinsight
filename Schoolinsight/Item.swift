//
//  Item.swift
//  Schoolinsight
//
//  Created by 徐化军 on 2026/1/5.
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
