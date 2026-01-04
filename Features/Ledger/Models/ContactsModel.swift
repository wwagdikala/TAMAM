//
//  ContactsModel.swift
//  TODOApp
//
//  Created by Wagdi Kala on 04/01/2026.
//
import Foundation
import SwiftUI

@MainActor
@Observable
class ContactsModel {
    var contacts: [Contact] = []
    var repository: ContactsRepositoryProtocol
    var isLoading = false
    var errorMessage: String?
    
    init(repository: ContactsRepositoryProtocol) {
        self.repository = repository
    }
    
    func loadContacts() async {
        isLoading = true
        
        do {
            for try await contacts in repository.listenToContacts() {
                self.contacts = contacts
                self.isLoading = false
            }
        } catch {
            self.errorMessage = "Failed to fetch tasks: \(error.localizedDescription)"
            self.isLoading = false
        }
    }
    
    func addContact(contactName: String) {
        let contact = Contact(name: contactName)
        withAnimation {
            self.contacts.append(contact)
        }
        Task {
            do {
                try await repository.addContact(contact)
            } catch {
                self.errorMessage = "Failed to add ledger: \(error.localizedDescription)"
                if let index = contacts.firstIndex(where: { $0.id == contact.id }) {
                    contacts.remove(at: index)
                }
            }
        }
    }
}
