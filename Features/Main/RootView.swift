//
//  RootView.swift
//  TODOApp
//
//  Created by Wagdi Kala on 02/01/2026.
//

import SwiftUI


struct RootView: View {
    @State private var model = MainModel()
    
    var body: some View {
        Group {
            if model.isLoading {
                ZStack {
                    Color.white.ignoresSafeArea()
                    Text("TAMAM")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                }
                .transition(.opacity.animation(.easeInOut(duration: 0.3)))
            } else if model.isUserLoggedIn {
                AppTabView(model: model)
                    .transition(.opacity)
            } else {
                SignInView()
                    .transition(.opacity)
            }
        }
        .animation(.default, value: model.isLoading)
        .animation(.default, value: model.isUserLoggedIn)
    }
}
