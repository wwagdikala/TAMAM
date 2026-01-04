//
//  LedgerContactView.swift
//  TODOApp
//
//  Created by Wagdi Kala on 04/01/2026.
//

import SwiftUI

struct LedgerContactView: View {
    var item: LedgerItem
    var body: some View {
        Text(item.contactNameSnapshot ?? "")
    }
}

//#Preview {
//    LedgerContactView(item: LedgerItem(contact: "Jake and Hadas", event: "Wddeing", balance: 300))
//}
