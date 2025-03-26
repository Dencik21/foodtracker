//
//  EntryDeataisSheetUIView.swift
//  FoodTracker
//
//  Created by Denys Ilchenko on 26.03.25.
//

import SwiftUI

struct EntryDeataisSheetUIView: View {
    let entry: Entry
    var body: some View {
        ZStack {
            BackgroundUIView()
            VStack(spacing: 10) {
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
        }
        .frame(maxWidth: .infinity)
        .background(
            Image("hintergrund")
                .resizable()
                .scaledToFill()
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    Color.black.opacity(0.3)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                ))
         .navigationTitle("Entry Details")
    }
}


