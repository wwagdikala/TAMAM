//
//  ContactRepositoryProtocol.swift
//  TODOApp
//
//  Created by Wagdi Kala on 04/01/2026.
//

protocol ContactsRepositoryProtocol {
    func addContact(_ item: Contact) async throws
    func updateContact(_ item: Contact) async throws
    func deleteContact(_ id: String) async throws
    func listenToContacts() -> AsyncThrowingStream<[Contact], Error>
}
