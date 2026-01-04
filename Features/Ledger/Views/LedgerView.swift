//
    //  LedgerView.swift
    //  TODOApp
    //
    //  Created by Wagdi Kala on 03/01/2026.
    //

    import SwiftUI

    struct LedgerView: View {
        let ledgerModel: LedgerModel
        let contactsModel: ContactsModel
        
        @State private var searchText = ""
        @State var contactName = ""
        
        var body: some View {
            NavigationStack {
                VStack(alignment: .leading) {
                    List {
                        ForEach (contactsModel.contacts) { contact in
                            LedgerContactRow(contantName: contact.name, balance: ledgerModel.balance(for: contact.id ?? "")) {
                                ()
                            }
                        }
                    }
                    .listStyle(.plain)
                    
                    HStack {
                        TextField("Contant name", text: $contactName)
                        Button {
                            contactsModel.addContact(contactName: contactName)
                        } label: {
                            Text("Add")
                        }

                    }
                }
                .navigationTitle("Ledger")
                .searchable(text: $searchText, prompt: "Seacrh")
                .task {
                    await contactsModel.loadContacts()
                }
            }
        }
    }

    //#Preview {
    //    LedgerView(model: LedgerModel(repository: MockLedgerRepository()))
    //}
