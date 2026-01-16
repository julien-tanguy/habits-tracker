//
//  Habits_TrackerApp.swift
//  Habits Tracker
//
//  Created by julien tanguy on 12/01/2026.
//

import SwiftUI
import SwiftData

@main
struct Habits_TrackerApp: App {

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Habit.self])
    }
}
