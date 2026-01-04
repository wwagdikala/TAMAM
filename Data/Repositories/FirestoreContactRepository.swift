//
//  FirestoreContactRepository.swift
//  TODOApp
//
//  Created by Wagdi Kala on 04/01/2026.
//

import FirebaseFirestore
import FirebaseAuth

class FirebaseContactRepository: ContactsRepositoryProtocol {
    
    
    private var db: CollectionReference? {
        guard let userId = Auth.auth().currentUser?.uid else { return nil }
        return Firestore.firestore().collection("users").document(userId).collection("contacts")
    }
    
    func updateContact(_ contact: Contact) async throws {
        guard let db = db, let id = contact.id else { throw AuthError.invalidItem }
        try db.document(id).setData(from: contact, merge: true)
    }
    
    func deleteContact(_ id: String) async throws {
        guard let db = db else { throw AuthError.notLoggedIn }
        try await db.document(id).delete()
    }
    
    // MARK: - Write
    func addContact(_ contact: Contact) throws {
        guard let db = db else { return }
        // The "Reserve, Assign, Save" pattern
        let docRef = db.document()
        var newContact = contact
        newContact.id = docRef.documentID
        try docRef.setData(from: newContact)
    }
    
    // MARK: - Read
    // Using AsyncStream so your "Pick a Contact" list is always live
    func listenToContacts() -> AsyncThrowingStream<[Contact], Error> {
        AsyncThrowingStream { continuation in
            guard let db = db else {
                continuation.finish()
                return
            }
            
            let listener = db.order(by: "name").addSnapshotListener { snapshot, error in
                if let error = error {
                    continuation.finish(throwing: error)
                    return
                }
                
                let contacts = snapshot?.documents.compactMap {
                    try? $0.data(as: Contact.self)
                } ?? []
                
                continuation.yield(contacts)
            }
            
            continuation.onTermination = { @Sendable _ in
                listener.remove()
            }
        }
    }
}
