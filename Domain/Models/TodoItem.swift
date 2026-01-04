//
//  Task.swift
//  Glass
//
//  Created by Wagdi Kala on 22/12/2025.
//
import Foundation
import FirebaseFirestore

struct TodoItem: Identifiable, Codable {
    @DocumentID var id: String?
    var title: String
    var dueDate: Date?
    var isCompleted: Bool
    let createdAt: Date
    
    init(title: String, dueDate: Date? = nil, isCompleted: Bool = false, createdAt: Date = Date.now) {
        self.title = title
        self.dueDate = dueDate
        self.isCompleted = isCompleted
        self.createdAt = createdAt
    }
}

extension TodoItem {
    static let mockTodoItems =  [
        TodoItem(title: "Buy stuff"),
        TodoItem(title: "Go to Gym"),
        TodoItem(title: "Complete hilan", isCompleted: true),
        TodoItem(title: "Play with kids"),
    ]
}
