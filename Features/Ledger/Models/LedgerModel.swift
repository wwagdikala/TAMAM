//
//  LedgerModel.swift
//  TODOApp
//
//  Created by Wagdi Kala on 04/01/2026.
//
import Observation
import Foundation
import SwiftUI

@MainActor
@Observable
class LedgerModel {
    var ledgerItems: [LedgerItem] = []
    var repository: LedgerRepositoryProtocol
    var isLoading = false
    var errorMessage: String?
    
    init(repository: LedgerRepositoryProtocol) {
        self.repository = repository
    }
    
    func loadLedgerHistory(contactId: String) async -> [LedgerItem] {
        isLoading = true
        do {
            let history = try await repository.fetchTransactions(forContactId: contactId)
            isLoading = false
            return history
        } catch {
            self.errorMessage = "Failed load ledgers: \(error.localizedDescription)"
        }
        return []
    }
    
    func addLedgerItem(item: LedgerItem) {
        withAnimation {
            self.ledgerItems.append(item)
        }
        Task {
            do {
                try await repository.addTransaction(item)
            } catch {
                self.errorMessage = "Failed to add ledger: \(error.localizedDescription)"
                if let index = ledgerItems.firstIndex(where: { $0.id == item.id }) {
                    ledgerItems.remove(at: index)
                }
            }
        }
    }
    
    func balance(for contactId: String) -> Double {
        ledgerItems.filter { $0.contactId == contactId }
            .reduce(0) { total, entry in
                // Assuming 'amount' is positive for credit, negative for debit
                // Adjust logic if you store type (credit/debit) separately
                total + entry.amount
            }
    }
}
