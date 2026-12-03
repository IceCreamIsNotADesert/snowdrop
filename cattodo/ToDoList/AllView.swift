//
//  AllView.swift
//  cattodo
//
//  Created by Dhanush  on 2/12/26.
//

import SwiftUI

struct AllView: View {
    
    @Binding var todoItems: [ToDoItem]
    @State private var areCompletedTodoItemsVisible = false
    @State private var completedTasks: [ToDoItem] = []
    @State private var creatingNewTodoItem = false
    @State var newTodoItem = ToDoItem(todo: "", itemProgress: .incomplete, importance: 1)
    
    func getButtonSymbol(todoItem: ToDoItem) -> String {
        switch todoItem.itemProgress {
        case .incomplete:
            return "circle"
        case .inProgress:
            return "circle.lefthalf.filled"
        case .completed:
            return "inset.filled.circle"
        }
    }
    
    var body: some View {
        List {
            ForEach($todoItems) { $todoItem in
                if todoItem.itemProgress != .completed {
                    let buttonSymbol = getButtonSymbol(todoItem: todoItem)
                    HStack {
                        Button {
                            withAnimation(.linear) {
                                todoItem.itemProgress = .completed
                            }
                        } label: {
                            Image(systemName: buttonSymbol)
                        }
                        .buttonStyle(.borderless)
                        TextField("Task", text: $todoItem.todo)
                            .onSubmit {
                                if todoItem.todo == "" {
                                    todoItems.removeAll(where: {$0.id == todoItem.id})
                                }
                            }
                    }
                }
            }
            if creatingNewTodoItem {
                HStack {
                    Button {
                        newTodoItem.itemProgress = .completed
                    } label: {
                        Image(systemName: "circle")
                    }
                    .buttonStyle(.borderless)
                    TextField("Task", text: $newTodoItem.todo)
                        .onSubmit {
                            if newTodoItem.todo == "" {
                                todoItems.removeAll(where: {$0.id == newTodoItem.id})
                            } else {
                                print("hi!")
                                todoItems.append(newTodoItem)
                                creatingNewTodoItem = false
                                newTodoItem = ToDoItem(todo: "", itemProgress: .incomplete, importance: 1)
                            }
                        }
                }
            }
            Button {
                areCompletedTodoItemsVisible.toggle()
            } label: {
                Label("Show completed tasks", systemImage: areCompletedTodoItemsVisible ? "chevron.down" : "chevron.right")
                    .font(.caption)
            }
            if areCompletedTodoItemsVisible {
                ForEach($todoItems) { $todoItem in
                    if todoItem.itemProgress == .completed {
                        let buttonSymbol = getButtonSymbol(todoItem: todoItem)
                        HStack {
                            Button {
                                    todoItem.itemProgress = .incomplete
                            } label: {
                                Image(systemName: buttonSymbol)
                            }
                            .buttonStyle(.borderless)
                            TextField("Task", text: $todoItem.todo)
                                .onSubmit {
                                    if todoItem.todo == "" {
                                        todoItems.removeAll(where: {$0.id == todoItem.id})
                                    }
                                }
                        }
                    }
                }
            }
        }
        .toolbar() {
            Button {
                
            } label: {
                Image(systemName: "")
            }
            Button {
                creatingNewTodoItem = true
            } label: {
                Image(systemName: "plus")
            }
        }
        .navigationTitle("All")
    }
}
