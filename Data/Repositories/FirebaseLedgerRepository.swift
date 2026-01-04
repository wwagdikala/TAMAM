//
//  FirebaseLedgerRepository.swift
//  TODOApp
//
//  Created by Wagdi Kala on 04/01/2026.
//
import Foundation
import FirebaseFirestore
import FirebaseAuth

class FirebaseLedgerRepository: LedgerRepositoryProtocol {
    
    private var db: CollectionReference? {
        guard let userId = Auth.auth().currentUser?.uid else { return nil }
        return Firestore.firestore().collection("users").document(userId).collection("ledger")
    }
    
    func addTransaction(_ item: LedgerItem) async throws {
        
        guard let db = db else { throw AuthError.notLoggedIn }
        let docRef = db.document()
        var newItem = item
        newItem.id = docRef.documentID
        
        try docRef.setData(from: newItem)
    }
    
    func updateTransaction(_ item: LedgerItem) async throws {
        guard let db = db, let id = item.id else { throw AuthError.invalidItem }
        try db.document(id).setData(from: item, merge: true)
    }
    
    func deleteTransaction(_ id: String) async throws {
        guard let db = db else { throw AuthError.notLoggedIn }
        try await db.document(id).delete()
    }
    
    func fetchRecentTransactions(limit: Int) async throws -> [LedgerItem] {
        guard let db = db else { return [] }
        
        let snapshot = try await db
            .order(by: "date", descending: true) // Newest first
            .limit(to: limit)
            .getDocuments()
        
        // compactMap handles the decoding + removes nil errors automatically
        return snapshot.documents.compactMap { try? $0.data(as: LedgerItem.self) }
    }
    
    func fetchTransactions(forContactId contactId: String) async throws -> [LedgerItem] {
        guard let db = db else { return [] }
        
        let snapshot = try await db
            .whereField("contactId", isEqualTo: contactId) // ðŸ‘ˆ The Filter
            .order(by: "date", descending: true)
            .getDocuments()
        
        return snapshot.documents.compactMap { try? $0.data(as: LedgerItem.self) }
    }
}

enum AuthError: Error {
    case notLoggedIn
    case invalidItem
}
