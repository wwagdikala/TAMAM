//
//  TaskRepositoryProtocol.swift
//  Glass
//
//  Created by Wagdi Kala on 24/12/2025.
//

protocol TodoRepositoryProtocol {
    func fetchTodoItems() async throws -> [TodoItem]
    func addTodoItem(todoItem: TodoItem) async throws
    func deleteTask(todoItem: TodoItem) async throws
    func toggoleCompletion(todoItem: TodoItem) async throws
    func listenToTodos() -> AsyncThrowingStream<[TodoItem], Error>
}
