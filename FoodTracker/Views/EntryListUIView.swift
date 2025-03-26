//
//  EntryListUIView.swift
//  FoodTracker
//
//  Created by Denys Ilchenko on 24.03.25.
//

import SwiftUI

struct EntryListUIView: View {
    @Binding var meals: [Entry]
    @Binding var snacks: [Entry]
    @Binding var drinks: [Entry]
    @State var showDeleteAlert: Bool = false
    @State private var showSheet = false
    @State private var showDetailSheet: Bool = false
    @State private var selectedEntry: Entry?
    
    
    var body: some View {
        NavigationStack{
            ZStack {
                BackgroundUIView()
                   
                
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        DeleteAllButtonUIView(showDeleteAlert: $showDeleteAlert)
                        Spacer()
                    }
                    .padding(.horizontal)
                    
                    List {
                        
                        Section("Meals") {
                            ForEach($meals) { $entry in
                                EntryRowUIView(entry: $entry, entries: $meals, selectedEntry: $selectedEntry)
                            }
                        }
                        Section("Snacks") {
                            ForEach($snacks) { $entry in
                                EntryRowUIView(entry: $entry, entries: $snacks, selectedEntry: $selectedEntry)
                            }
                        }
                        Section("Drinks") {
                            ForEach($drinks) { $entry in
                                EntryRowUIView(entry: $entry, entries: $drinks, selectedEntry: $selectedEntry)
                            }
                        }
                    }
                }
                
                .navigationTitle(Text("Einträge"))
                .alert("Möchtest du alle Einträge löschen?", isPresented: $showDeleteAlert) {
                    Button("Ja") {
                        meals.removeAll()
                        snacks.removeAll()
                        drinks.removeAll()
                    }
                    Button("Nein", role: .cancel) {}
                }
            }
        }
        
    }
}




