//
//  HomeView.swift
//  TODOApp
//
//  Created by Wagdi Kala on 29/12/2025.
//

import SwiftUI

struct HomeView: View {
    var model: MainModel
    @State var showMenu = false
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    Text("Our Wedding")
                        .font(.title)
                        .fontWeight(.semibold)
                    Spacer()
                    Image(systemName: "line.3.horizontal")
                        .onTapGesture {
                            showMenu = !showMenu
                        }
                }
                HStack {
                    Text("72 Days to go")
                    Spacer()
                }
                
                
                CardView(color: Color(hex: "#AA77ED")) {
                    VStack {
                        Text("Days to go")
                            .foregroundStyle(.white)
                        LinearProgressView(value: 0.2, shape: Capsule())
                            .tint(Gradient(colors: [.white, .white]))
                            .frame(height: 18)
                    }
                }
                Spacer()
            }
            .padding(.horizontal, 16)
            .sheet(isPresented: $showMenu) {
                Button {
                    showMenu = false
                    Task {
                        try? await Task.sleep(nanoseconds: 0_400_000_000) // 0.4 Seconds
                        
                        // 3. NOW it is safe to destroy the view
                        model.logout()
                    }
                } label: {
                    Text("Log out")
                }
                .buttonStyle(.secondary)
                .presentationDetents([.medium])
            }
        }
    }
}



#Preview {
    HomeView(model: MainModel())
}
