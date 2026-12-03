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
    @State private var sortOption: SortBy = .date
    var sortedTodoItems: [ToDoItem] {
        switch sortOption {
        case .name:
            return todoItems.sorted {$0.todo < $1.todo}
        case .date:
            return todoItems.sorted {$0.dateCreated < $1.dateCreated}
        case .importance:
            return todoItems.sorted { $0.importance < $1.importance }
        }
    }
    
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
            ForEach(sortedTodoItems) { currentTodoItem in
                if currentTodoItem.itemProgress != .completed {
                    let buttonSymbol = getButtonSymbol(todoItem: currentTodoItem)
                    HStack {
                        Button {
                            if let _ = todoItems.firstIndex(where: {$0.id == currentTodoItem.id}) {
                                todoItems[todoItems.firstIndex(where: {$0.id == currentTodoItem.id})!].itemProgress = .completed
                            }
                        } label: {
                            Image(systemName: buttonSymbol)
                        }
                        .buttonStyle(.borderless)
                        if let _ = todoItems.firstIndex(where: {$0.id == currentTodoItem.id}) {
                            TextField("Task", text: $todoItems[todoItems.firstIndex(where: {$0.id == currentTodoItem.id})!].todo)
//                                .onSubmit {
//                                    if todoItems.firstIndex(where: {$0.id == currentTodoItem.id}).todo == "" {
//                                        todoItems.removeAll(where: {$0.id == todoItem.id})
//                                    }
//                                }
                        }
                        Divider()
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
            if areCompletedTodoItemsVisible {
                ForEach(sortedTodoItems) { currentTodoItem in
                    if currentTodoItem.itemProgress == .completed {
                        let buttonSymbol = getButtonSymbol(todoItem: currentTodoItem)
                        HStack {
                            Button {
                                if let _ = todoItems.firstIndex(where: {$0.id == currentTodoItem.id}) {
                                    todoItems[todoItems.firstIndex(where: {$0.id == currentTodoItem.id})!].itemProgress = .incomplete
                                }
                            } label: {
                                Image(systemName: buttonSymbol)
                            }
                            .buttonStyle(.borderless)
                            if let _ = todoItems.firstIndex(where: {$0.id == currentTodoItem.id}) {
                                TextField("Task", text: $todoItems[todoItems.firstIndex(where: {$0.id == currentTodoItem.id})!].todo)
    //                                .onSubmit {
    //                                    if todoItems.firstIndex(where: {$0.id == currentTodoItem.id}).todo == "" {
    //                                        todoItems.removeAll(where: {$0.id == todoItem.id})
    //                                    }
    //                                }
                            }
                            Divider()
                        }
                    }
                }
            }
        }
        .toolbar() {
            Menu {
                Text("Filters")
                Toggle(isOn: $areCompletedTodoItemsVisible) {
                    Text("Show completed tasks")
                }
                Picker (selection: $sortOption) {
                    ForEach(SortBy.allCases) { sortByOption in
                        Text("Sort by \(sortByOption.rawValue)").tag(sortByOption)
                    }
                } label: {
                    HStack {
                        Image(systemName: "arrow.up.arrow.down")
                        Text("Sort by")
                    }
                }
                .pickerStyle(.inline)
            } label: {
                Image(systemName: "line.3.horizontal.decrease")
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
