//
//  Dice.swift
//  DiceRoller
//
//  Created by Mohsin khan on 05/12/2025.
//

import SwiftUI
import Foundation

struct Dice{
    let sides : Int
    
    func roll() -> Int {
        Int.random(in: 1...sides)
    }
}
