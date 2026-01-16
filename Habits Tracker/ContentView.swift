//
//  ContentView.swift
//  Habits Tracker
//
//  Created by julien tanguy on 12/01/2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    // Récuperer toutes les habits
    @Query var habits: [Habit]
    // Passe a True pour ouvrir la fenetre permettant l'ajout d'une habit
    @State private var showAddHabitView = false
    @Environment(\.modelContext) var modelContext

    var body: some View {
        VStack(alignment: .leading) {
            HStack{
                Text("Habits Tracker")
                    .font(.title)
                    .bold()
                    .foregroundColor(.primary)
                Spacer()
                Button {
                    showAddHabitView = true
                } label: {
                    Image(systemName: "plus")
                        .font(.title2)
                        .padding(8)
                        .background(Color.green)
                        .foregroundColor(Color.white)
                        .clipShape(Circle())
                }
            }
            .padding()
            if habits.isEmpty{
                List {
                    Text("Aucune habitute a afficher")
                }
            }else{
                List{
                    ForEach(habits){ habit in
                        VStack{
                            HStack{
                                Text("\(habit.title) - série en cours : \(habit.currentStreak) 🔥")
                                    .bold()
                            }
                            .padding()
                            HStack {
                                Button {
                                    streakValidation(habit: habit)
                                } label: {
                                    Text("Compléter aujourd’hui")
                                        .fontWeight(.semibold)
                                        .foregroundColor(.white)
                                        .padding(.vertical, 10)
                                        .padding(.horizontal, 24)
                                        .background(Color.green)
                                        .cornerRadius(25)
                                        .frame(maxWidth: .infinity, alignment: .center)
                                }
                            }
                            .padding()
                        }
                        .swipeActions(edge: .trailing){
                            Button(role: .destructive) { modelContext.delete(habit) } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                        }
                          
                    }
                }
            }
        }
        .sheet(isPresented: $showAddHabitView){
            AddHabitView()
        }
    }
    // MARK: - Actions
    
    func streakValidation(habit : Habit) {
        let calendar = Calendar.current
            let today = Date()

            guard let lastDate = habit.lastCompletedDate else {
                // Jamais complétée
                habit.currentStreak = 1
                habit.lastCompletedDate = today
                return
            }

            if calendar.isDateInToday(lastDate) {
                // Déjà complétée aujourd’hui → rien à faire
                return
            }

            if calendar.isDateInYesterday(lastDate) {
                habit.currentStreak += 1
            } else {
                habit.currentStreak = 1
            }

            habit.lastCompletedDate = today
    }
    
}

#Preview {
    ContentView()
}
