//
//  CardView.swift
//  TODOApp
//
//  Created by Wagdi Kala on 02/01/2026.
//

import SwiftUI

struct CardView<Content: View>: View {
    let content: Content
    let color: Color
    
    init(color: Color = Color(.systemBackground), @ViewBuilder content: () -> Content) {
        self.content = content()
        self.color = color
    }
    
    var body: some View {
       content
            .padding() // Internal padding for the content
            .background(color) // White in light mode, Black in dark
            .cornerRadius(25)
            .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}
