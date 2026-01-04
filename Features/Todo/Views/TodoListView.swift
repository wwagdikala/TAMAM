//
//  TaskListView.swift
//  Glass
//
//  Created by Wagdi Kala on 22/12/2025.
//

import SwiftUI

struct TodoListView: View {
    @State var model: TodoListModel
    @State private var newTaskTitle: String = ""
    
    var body: some View {
        NavigationStack {
            VStack {
                List {
                    ForEach(model.todoItems) { todo in
                        TodoItemRow(
                            todo: todo,
                            onDelete: {
                                model.deleteTask(todoItem: todo)
                            },
                            onToggle: {
                                model.toggleTask(todoItem: todo)
                            }
                        )
                    }
                }
                .listStyle(.plain)
                .overlay {
                    if model.isLoading {
                        ProgressView("Loading...")
                            .controlSize(.large)
                            .padding()
                            .background(.ultraThinMaterial)
                            .cornerRadius(10)
                    }
                }
                .disabled(model.isLoading)
                
                HStack {
                    TextField("Add new task", text: $newTaskTitle)
                        .textFieldStyle(.roundedBorder)
                    Button {
                        guard !newTaskTitle.isEmpty else { return }
                        model.addTask(title: newTaskTitle)
                        newTaskTitle = ""
                    } label: {
                        Image(systemName: "paperplane.fill")
                            .font(.title2)
                    }
                    .disabled(newTaskTitle.isEmpty)
                }
                .padding()
                .background(Color(UIColor.systemBackground))
            }
            .alert("Error", isPresented: Binding(
                get: { model.errorMessage != nil },
                set: { _ in model.errorMessage = nil }
            )) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(model.errorMessage ?? "Unknown error")
            }
            .task {
                await model.loadTasks()
            }
            .navigationTitle("Checklist")
        }
    }
}

#Preview {
    TodoListView(model: TodoListModel(repository: MockTodoRepository()))
}
