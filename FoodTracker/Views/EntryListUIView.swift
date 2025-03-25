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
    @State var showDeleteAlert: Bool = false
    @State private var showSheet = false
    @State private var showDetailSheet: Bool = false
    @State private var selectedEntry: Entry?
    
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Button {
                    showDeleteAlert = true
                } label: {
                    Label("Alle Einträge löschen", systemImage: "trash")
                        .font(.callout)
                        .foregroundColor(.red)
                        .padding(.vertical, 8)
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                        .shadow(radius: 3)
                }
                Spacer()
            }
            .padding(.horizontal)
            
            List {
                Text("Einträge")
                    .font(.title2)
                    .fontWeight(.light)
                    .padding(.bottom, 5)
                    .shadow(radius: 3)
                
                Section("Meals") {
                    ForEach($meals) { $entry in
                        VStack(alignment: .leading) {
                            EntryUIView(entry: $entry)
                                .onTapGesture {
                                    selectedEntry = entry
                                }
                        }
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) {
                                if let index = meals.firstIndex(where: { $0.id == entry.id }) {
                                    meals.remove(at: index)
                                }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
                
                Section("Snacks") {
                    ForEach($snacks) { $entry in
                        VStack(alignment: .leading) {
                            EntryUIView(entry: $entry)
                                .onTapGesture {
                                    selectedEntry = entry
                                }
                        }
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) {
                                if let index = snacks.firstIndex(where: { $0.id == entry.id }) {
                                    snacks.remove(at: index)
                                }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
                
                Section("Drinks") {
                    ForEach($drinks) { $entry in
                        VStack(alignment: .leading) {
                            EntryUIView(entry: $entry)
                                .onTapGesture {
                                    selectedEntry = entry
                                }
                        }
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) {
                                if let index = drinks.firstIndex(where: { $0.id == entry.id }) {
                                    drinks.remove(at: index)
                                }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
            }
            .sheet(item: $selectedEntry) { entry in
                VStack(spacing: 10) {
                    Text("Details")
                        .font(.title)
                        .foregroundColor(.white)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "fork.knife")
                                .foregroundColor(.blue)
                            Text("Gericht: \(entry.title)")
                                .font(.title3)
                                .foregroundColor(.white)
                        }
                        HStack {
                            Image(systemName: "flame")
                                .foregroundColor(.orange)
                            Text("Calories: \(entry.calories) kcal")
                                .font(.title3)
                                .foregroundColor(.white)
                        }
                        HStack {
                            Image(systemName: "clock")
                                .foregroundColor(.green)
                            Text("Date: \(entry.date, style: .date)")
                                .font(.title3)
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.horizontal, 15)
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity)
                .frame(height: 150)
                .background(
                    Image("hintergrund")
                        .resizable()
                        .scaledToFill()
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                        Color.black.opacity(0.3)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        )
                )
                .presentationDetents([.height(150)])
                .presentationDragIndicator(.visible)
            }
            
            HStack {
                Spacer()
                Button {
                    showSheet = true
                } label: {
                    Label("Neuer Eintrag", systemImage: "plus")
                        .font(.callout)
                        .foregroundColor(.blue)
                        .padding(.vertical, 8)
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                        .shadow(radius: 3)
                }
                .padding(.horizontal)
            }
            
            .listStyle(.insetGrouped)
            .alert("Möchtest du alle Einträge löschen?", isPresented: $showDeleteAlert) {
                Button("Ja") {
                    meals.removeAll()
                    snacks.removeAll()
                    drinks.removeAll()
                }
                Button("Nein", role: .cancel) {}
            }
            .sheet(isPresented: $showSheet) {
                VStack {
                    HStack {
                        Spacer()
                        Button {
                            showSheet = false
                        } label: {
                            Label("", systemImage: "arrowshape.turn.up.backward.fill")
                                .font(.title2)
                                .foregroundColor(.blue)
                                .padding(10)
                                .background(Color(.systemGray6))
                                .shadow(radius: 6)
                        }
                    }
                    NewEntryFormUIView(meals: $meals, snacks: $snacks, drinks: $drinks, showSheet: $showSheet)
                        .presentationDetents([.medium])
                        .background(Color(.systemBackground))
                }
            }
        }
    }
}

#Preview {
    EntryListUIView()
}
