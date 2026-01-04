//
//  FirebaseTodoRepository.swift
//  TODOApp
//
//  Created by Wagdi Kala on 28/12/2025.
//

import Foundation
import FirebaseFirestore

class FirebaseTodoRepository: TodoRepositoryProtocol {
    
    private let db = Firestore.firestore().collection("todos")
    
    func fetchTodoItems() async throws -> [TodoItem] {
        let snapshot = try await db.getDocuments()
        
        // Convert JSON -> TodoItem automatically
        return snapshot.documents.compactMap { document in
            try? document.data(as: TodoItem.self)
        }
    }
    
    func listenToTodos() -> AsyncThrowingStream<[TodoItem], Error> {
        return AsyncThrowingStream { continuation in
            let listener = db.addSnapshotListener { snapshot, error in
                if let error = error {
                    continuation.finish(throwing: error)
                    return
                }
                
                guard let documents = snapshot?.documents else {
                    continuation.yield([])
                    return
                }
                
                let todos = documents.compactMap{ try? $0.data(as: TodoItem.self) }
                continuation.yield(todos)
            }
            
            continuation.onTermination = { @Sendable _ in
                listener.remove()
            }
        }
    }
    
    func addTodoItem(todoItem: TodoItem) async throws {
        let docRef = if let id = todoItem.id {
            db.document(id)
        } else {
            db.document() // Auto-generates a new ID
        }
        
        // 2. Save the data to that reference
        try docRef.setData(from: todoItem)
    }
    
    func deleteTask(todoItem: TodoItem) async throws {
        guard let id = todoItem.id else { return }
        try await db.document(id).delete()
    }
    
    func toggoleCompletion(todoItem: TodoItem) async throws {
        guard let id = todoItem.id else { return }
        
        try await db.document(id).updateData(["isCompleted": !todoItem.isCompleted])
    }
    
    
}
