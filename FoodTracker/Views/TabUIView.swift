//
//  TabUIView.swift
//  FoodTracker
//
//  Created by Denys Ilchenko on 26.03.25.
//

import SwiftUI

struct TabUIView: View {
    @State var meals: [Entry] = [
        Entry(id: "1", title: "Spagetti Bolognese", date: Date(), calories: 850),
        Entry(id: "2", title: "Gegrilltes Hähnchen mit Gemüse", date: Date(), calories: 650),
        Entry(id: "3", title: "Rinderstroganoff", date: Date(), calories: 700),
        Entry(id: "4", title: "Milichreis", date: Date(), calories: 400)
    ]
    
    @State var snacks: [Entry] = [
        Entry(id: "5", title: "Apfel", date: Date(), calories: 90),
        Entry(id: "6", title: "Möhren mit Butter", date: Date(), calories: 150),
        Entry(id: "7", title: "Erdnussbutter", date: Date(), calories: 120),
    ]
    
    @State var drinks: [Entry] = [
        Entry(id: "8", title: "Milchkaffee", date: Date(), calories: 100),
        Entry(id: "9", title: "Organgensaft", date: Date(), calories: 150)
    ]
    init() {
        UITabBar.appearance().backgroundColor = .black
        UITabBar.appearance().unselectedItemTintColor = .white
    }
    var body: some View {
        TabView {
            Tab("Einträge",systemImage: "list.bullet"){
                EntryListUIView(meals: $meals, snacks: $snacks, drinks: $drinks)
            }
            Tab("Neuer Eintrag", systemImage: "plus"){
                NewEntryFormUIView(meals: $meals, snacks: $snacks, drinks: $drinks)
            }
            Tab("Daschboard", systemImage: "chart.pie.fill"){
                DashboardView()
            }
        }
    }
}
#Preview {
    TabUIView()
}
