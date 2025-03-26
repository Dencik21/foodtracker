//
//  BackgroundUIView.swift
//  FoodTracker
//
//  Created by Denys Ilchenko on 26.03.25.
//

import SwiftUI

struct BackgroundUIView: View {
    var body: some View {
       Image("hintergrund")
            .resizable()
            .scaledToFill()
            .ignoresSafeArea()
            .frame(maxWidth: 400)
            .padding(.horizontal, 20)
            .background(Color.white.opacity(0.9))
            .cornerRadius(12)
            .overlay(Color.black.opacity(0.3))
            .blur(radius: 2)
    }
}

#Preview {
    BackgroundUIView()
}
