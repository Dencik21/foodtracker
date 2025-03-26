//
//  DeleteAllButtonUIView.swift
//  FoodTracker
//
//  Created by Denys Ilchenko on 26.03.25.
//

import SwiftUI

struct DeleteAllButtonUIView: View {
    @Binding var showDeleteAlert: Bool
    var body: some View {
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
    }
}

