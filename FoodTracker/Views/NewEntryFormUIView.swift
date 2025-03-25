//
//  NewEntryFormUIView.swift
//  FoodTracker
//
//  Created by Denys Ilchenko on 25.03.25.
//

import SwiftUI

struct NewEntryFormUIView: View {
    @Binding var meals: [Entry]
    @Binding var snacks: [Entry]
    @Binding var drinks: [Entry]
    @Binding var showSheet: Bool
    
    @State private var title: String = ""
    @State private var calories: String = ""
    @State private var selectedCategory: EntryCategory?
    
    enum EntryCategory: String, CaseIterable {
        case meal = "Meals"
        case snack = "Snacks"
        case drink = "Drinks"
    }
    
    var body: some View {
        Form {
            Section(header: Text("Eintrag hinzufügen")) {
                TextField("Gericht", text: $title)
                TextField("Kalorien", text: $calories)
                Picker("Kategorie", selection: $selectedCategory) {
                    ForEach(EntryCategory.allCases, id: \.self) { category in
                        Text(category.rawValue).tag(category)
                    }
                }
                DatePicker("Datum", selection: .constant(Date()))
            }
            Button{
                addEntry()
                showSheet = false
            } label: {
                Label("Hinzufügen", systemImage: "plus")
            }
            .disabled(title.isEmpty || calories.isEmpty || selectedCategory == nil)
        }
    }
    func addEntry() {
        let newEntry = Entry(id: UUID().uuidString, title: title, date: .now, calories: Int(calories) ?? 0)
        switch selectedCategory  {
        case .meal:
            meals.append(newEntry)
        case .snack:
            snacks.append(newEntry)
        case .drink:
            drinks.append(newEntry)
        default:
            print("Nichts gefunden")
        }
        title = ""
        calories = ""
        self.selectedCategory = nil
    }
}
