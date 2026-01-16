//
//  Habit.swift
//  Habits Tracker
//
//  Created by julien tanguy on 12/01/2026.
//

import SwiftUI
import SwiftData

@Model
class Habit {
    
    var id : UUID
    var title : String
    var currentStreak : Int
    var lastCompletedDate : Date?
    
    init(title: String, currentStreak: Int, lastCompletedDate: Date? = nil) {
        self.id = UUID()
        self.title = title
        self.currentStreak = currentStreak
        self.lastCompletedDate = lastCompletedDate
    }
}
