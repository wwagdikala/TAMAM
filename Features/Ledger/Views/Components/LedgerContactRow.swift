//
//  LedgerContactRow.swift
//  TODOApp
//
//  Created by Wagdi Kala on 04/01/2026.
//


import SwiftUI

struct LedgerContactRow: View {
    let contantName: String
    let balance: Double
    let handleTap : () -> Void
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(contantName)
                    .bold()
            }
            Spacer()
            HStack {
                Group {
                    Image(systemName: balance > 0 ? "arrow.turn.right.up" : (balance == 0 ? "" : "arrow.turn.right.down"))
                        .font(.footnote)
                    HStack {
                        Text("\(balance)")
                            .bold()
                        Image(systemName: "shekelsign")
                            .font(.caption)
                    }
                }
                .foregroundStyle(balance > 0 ? .green : (balance == 0 ? .gray : .red))
            }
            .onTapGesture {
                handleTap()
            }
        }
    }
}

#Preview {
    LedgerContactRow(contantName: "Wagdi", balance: -200) {
        ()
    }
}
