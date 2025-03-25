//
//  EntryUIView.swift
//  FoodTracker
//
//  Created by Denys Ilchenko on 24.03.25.
//

import SwiftUI

struct EntryUIView: View {
    @Binding var entry: Entry
    var body: some View {
        
        VStack(alignment: .leading){
            HStack{
                Text(entry.title)
                    .bold()
                Spacer()
                Text("\(entry.calories) kcal")
                    .padding(4)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                
            }
            HStack{
                Text(entry.date, style: .date)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        
    }
}

