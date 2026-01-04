//
//  LedgerRepository.swift
//  TODOApp
//
//  Created by Wagdi Kala on 04/01/2026.
//

protocol LedgerRepositoryProtocol {
    func addTransaction(_ item: LedgerItem) async throws
    func updateTransaction(_ item: LedgerItem) async throws
    func deleteTransaction(_ id: String) async throws
    
    // 2. The "Ledger Tab" Query (Global View)
    // Fetches everything, usually sorted by Date (Newest first)
    func fetchRecentTransactions(limit: Int) async throws -> [LedgerItem]
    
    // 3. The "Contact Detail" Query (Filtered View)
    // Fetches only transactions specific to one person
    func fetchTransactions(forContactId contactId: String) async throws -> [LedgerItem]
}
