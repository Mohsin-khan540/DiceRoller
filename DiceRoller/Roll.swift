//
//  Roll.swift
//  DiceRoller
//
//  Created by Mohsin khan on 05/12/2025.
//

import Foundation
import SwiftData

@Model
class Roll{
    var value: Int
       var sides: Int
       var date: Date
    
    init(value: Int, sides: Int, date: Date) {
        self.value = value
        self.sides = sides
        self.date = date
    }
}
