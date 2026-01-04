//
//  TaskRowView.swift
//  Glass
//
//  Created by Wagdi Kala on 22/12/2025.
//

import SwiftUI

struct TodoItemRow: View {
    let todo: TodoItem
    let onDelete: () -> Void
    let onToggle: () -> Void
    
    var body: some View {
        HStack {
            HStack {
                Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                VStack {
                    Text("\(todo.title)")
                        .strikethrough(todo.isCompleted)
                }
            }
            .contentShape(Rectangle())
            .onTapGesture {
                onToggle()
            }
            Spacer()
            Button {
                onDelete()
            } label: {
                Image(systemName: "trash")
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    TodoItemRow(todo: TodoItem.mockTodoItems[1], onDelete: {}, onToggle: {})
}
