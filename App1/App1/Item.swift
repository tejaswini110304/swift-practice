//
//  Item.swift
//  App1
//
//  Created by Venkata Yaswanth on 17/12/26.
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
