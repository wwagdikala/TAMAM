//
//  TaskListViewModel.swift
//  Glass
//
//  Created by Wagdi Kala on 22/12/2025.
//
import Foundation
import Observation
import SwiftUI

@MainActor
@Observable
class TodoListModel {
    
    var todoItems: [TodoItem] = []
    var errorMessage: String?
    var isLoading: Bool = false
    private let repository: TodoRepositoryProtocol
    
    init(repository: TodoRepositoryProtocol) {
        self.repository = repository
    }
    
    func loadTasks() async {
        isLoading = true
        
        do {
            for try await todos in repository.listenToTodos() {
                self.todoItems = todos
                self.isLoading = false
            }
        } catch {
            self.errorMessage = "Failed to fetch tasks: \(error.localizedDescription)"
            self.isLoading = false
        }
    }
    
    func addTask(title: String) {
        
        let newTodo = TodoItem(title: title)
        withAnimation {
            self.todoItems.append(newTodo)
        }
        Task {
            do {
                try await repository.addTodoItem(todoItem: newTodo)
            } catch {	
                if let index = todoItems.firstIndex(where: { $0.id == newTodo.id }) {
                    self.todoItems.remove(at: index)
                }
                self.errorMessage = "Failed to add task to the server: \(error.localizedDescription)"
            }
        }
    }
    
    func toggleTask(todoItem: TodoItem) {
        withAnimation {
            if let index = todoItems.firstIndex(where: { $0.id == todoItem.id }) {
                self.todoItems[index].isCompleted.toggle()
            }
        }
        Task {
            do {
                try await repository.toggoleCompletion(todoItem: todoItem)
            } catch {
                self.errorMessage = "Failed to update task: \(error.localizedDescription)"
            }
        }
    }
    
    func deleteTask(todoItem: TodoItem) {
        withAnimation {
            if let index = todoItems.firstIndex(where: { $0.id == todoItem.id }) {
                todoItems.remove(at: index)
            }
        }
        Task {
            do {
                try await repository.deleteTask(todoItem: todoItem)
            } catch {
                self.errorMessage = "Failed to delete task: \(error.localizedDescription)"
            }
        }
    }
}
