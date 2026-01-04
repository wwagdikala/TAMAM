//
//  LedgerItemRow.swift
//  TODOApp
//
//  Created by Wagdi Kala on 04/01/2026.
//
import SwiftUI

struct LedgerItemRow: View {
    let item: LedgerItem
    let handleTap : () -> Void
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(item.contactNameSnapshot ?? "")
                    .bold()
                Text(item.event)
            }
            Spacer()
            HStack {
                Group {
                    Image(systemName: item.amount > 0 ? "arrow.turn.right.up" : (item.amount == 0 ? "" : "arrow.turn.right.down"))
                        .font(.footnote)
                    HStack {
                        Text("\(item.amount)")
                            .bold()
                        Image(systemName: "shekelsign")
                            .font(.caption)
                    }
                }
                .foregroundStyle(item.amount > 0 ? .green : (item.amount == 0 ? .gray : .red))
            }
            .onTapGesture {
                handleTap()
            }
        }
    }
}

//#Preview {
//    ForEach (LedgerItem.mockLedgerItems) { item in
//        LedgerItemRow(item: item) {
//            ()
//        }
//    }
//}
