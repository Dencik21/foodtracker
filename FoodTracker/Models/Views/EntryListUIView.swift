//
//  EntryListUIView.swift
//  FoodTracker
//
//  Created by Denys Ilchenko on 24.03.25.
//

import SwiftUI

struct EntryListUIView: View {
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
    
    var body: some View {
        List {
            Section("Meals"){
                ForEach($meals) { entry in
                    VStack(alignment: .leading){
                        EntryUIView(entry: entry)
                    }
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive){
                            if let index = meals.firstIndex(where: {$0.id == entry.id }) {
                                meals.remove(at: index)
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    } // ende swiep
                    
                    
                }
            }
            
            Section("Snacks"){
                ForEach($snacks) { entry in
                    VStack(alignment: .leading){
                        EntryUIView(entry: entry)
                    }
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive){
                            if let index = meals.firstIndex(where: {$0.id == entry.id }) {
                                meals.remove(at: index)
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    } // ende swiep
                }
            }
            Section("Drinks"){
                ForEach($drinks){ entry in
                    VStack(alignment: .leading){
                        EntryUIView(entry: entry)
                    }
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive){
                            if let index = meals.firstIndex(where: {$0.id == entry.id }) {
                                meals.remove(at: index)
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    } // ende swiep
                }
            }
        }
        .listStyle(.insetGrouped)
    }
    
}


#Preview {
    EntryListUIView()
}
