//
//  MainTabView.swift
//  TODOApp
//
//  Created by Wagdi Kala on 29/12/2025.
//

import SwiftUI

struct AppTabView: View {
    @Bindable var model: MainModel
    
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                HomeView(model: model)
            }
            
            Tab("Todo", systemImage: "checklist") {
                TodoListView(model: TodoListModel(repository: model.todoRepository))
            }
            
            Tab("Ledger", systemImage: "gift.fill") {
                LedgerView(
                    ledgerModel: LedgerModel(repository: model.ledgerRepository),
                    contactsModel: ContactsModel(repository: model.contactsRepository)
                )
            }
        }
    }
}

#Preview {
    AppTabView(model: MainModel())
}
