//
//  DiceRollerApp.swift
//  DiceRoller
//
//  Created by Mohsin khan on 05/12/2025.
//

import SwiftUI
import SwiftData

@main
struct DiceRollerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.light)
        }
        .modelContainer(for : Roll.self)
    }
}
