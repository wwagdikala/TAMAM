//
//  LedgerItem.swift
//  TODOApp
//
//  Created by Wagdi Kala on 04/01/2026.
//
import Foundation
import FirebaseFirestore

struct LedgerItem: Identifiable, Codable {
    @DocumentID var id: String?
    var contactId: String
    var event: String
    var amount: Double
    var type: TransactionType
    var date: Date
    var contactNameSnapshot: String?
    
    init(contactId: String, event: String, amount: Double, type: TransactionType, date: Date) {
        self.contactId = contactId
        self.event = event
        self.amount = amount
        self.type = type
        self.date = Date.now
    }
}

enum TransactionType: Codable {
    case income
    case expense
}
