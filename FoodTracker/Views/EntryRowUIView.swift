//
//  EntryRowUIView.swift
//  FoodTracker
//
//  Created by Denys Ilchenko on 26.03.25.
//

import SwiftUI

struct EntryRowUIView: View {
    @Binding var entry: Entry
    @Binding var entries: [Entry]
    @Binding var selectedEntry: Entry?
    
    var body: some View {
        NavigationLink(destination: EntryDeataisSheetUIView(entry: entry)) {
            VStack(alignment: .leading) {
                EntryUIView(entry: $entry)
                    .onTapGesture {
                        selectedEntry = entry
                    }
            }
            .swipeActions(edge: .trailing) {
                Button(role: .destructive) {
                    if let index = entries.firstIndex(where: { $0.id == entry.id }) {
                        entries.remove(at: index)
                    }
                } label: {
                    Label("Delete", systemImage: "trash")
                }
            }
        }
      
    }
}

