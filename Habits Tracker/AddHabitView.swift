//
//  AddHabitView.swift
//  Habits Tracker
//
//  Created by julien tanguy on 12/01/2026.
//

import SwiftUI
import SwiftData

struct AddHabitView: View {
    // Permet de récupérer l'action de fermeture de la vue dans l’environnement (grâce à SwiftUI)
    @Environment(\.dismiss) var dismiss
    // Obligatoire si tu veux interagir avec SwiftData dans la vue
    @Environment(\.modelContext) var modelContext
    @State var title: String = ""
    
    var body: some View {
        let isDisabled = title.isEmpty
        VStack(alignment: .center) {
            Text("Ajouter une habitude")
                .font(.largeTitle)
                .padding()
                .bold()
            Form{
                Section("titre de l'habitude"){
                    TextField("Titre", text: $title)
                        .padding(10)
                        .cornerRadius(10)
                }
            }
            HStack{
                Button {
                    addHabit()
                } label: {
                    Text("Ajouter")
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.vertical, 10)
                        .padding(.horizontal, 24)
                        .background(
                            isDisabled
                            ? Color.gray
                            :
                            Color.green
                        )
                        .cornerRadius(25)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
                .disabled(isDisabled)
            }
        }
    }
    
    // MARK: - Actions
    
    func addHabit() {
        let habitToSave = Habit(title: title, currentStreak: 0)
        modelContext.insert(habitToSave)
        try? modelContext.save()
        dismiss()
    }
}
#Preview {
    AddHabitView()
}
