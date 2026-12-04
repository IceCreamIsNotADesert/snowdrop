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
    @State var newTodoItem = ToDoItem(todo: "", itemProgress: .incomplete, importance: 0)
    @State private var newTodoItemNotes = ""
    @State private var newTodoItemDueDate = Date.now
    @State private var sortOption: SortBy = .date
    let importanceScale = ["Low", "Medium", "High"]
    var sortedTodoItems: [ToDoItem] {
        switch sortOption {
        case .name:
            return todoItems.sorted {$0.todo < $1.todo}
        case .date:
            return todoItems.sorted {$0.dateCreated < $1.dateCreated}
        case .importance:
            return todoItems.sorted { $0.importance > $1.importance }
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
    func getPriorityButtonColor(todoItem: ToDoItem) -> Color {
        if todoItem.importance == 1 {
            return .yellow
        } else if todoItem.importance == 2 {
            return .orange
        } else if todoItem.importance == 3 {
            return .red
        } else {
            return .gray
        }
    }
    
    var body: some View {
        VStack(alignment: .leading){
            Text("All")
                .font(.title)
                .fontWeight(.bold)
                .padding(.leading)
                .padding(.top)
            List {
                //completed todo items
                ForEach(sortedTodoItems) { currentTodoItem in
                    if currentTodoItem.itemProgress != .completed {
                        if let _ = todoItems.firstIndex(where: {$0.id == currentTodoItem.id}) {
                            @State var buttonSymbol = getButtonSymbol(todoItem: currentTodoItem)
                            let todoItemIndex = todoItems.firstIndex(where: {$0.id == currentTodoItem.id})
                            @State var priorityButtonColor = getPriorityButtonColor(todoItem: currentTodoItem)
                            VStack{
                                HStack {
                                    Button {
                                        if currentTodoItem.itemProgress == .incomplete {
                                            todoItems[todoItemIndex!].itemProgress = .inProgress
                                        } else if currentTodoItem.itemProgress == .inProgress {
                                            todoItems[todoItemIndex!].itemProgress = .completed
                                        }
                                    } label: {
                                        Image(systemName: buttonSymbol)
                                    }
                                    .buttonStyle(.borderless)
                                    .frame(maxHeight: .infinity, alignment: .topLeading)
                                    VStack(alignment: .leading) {
                                        TextField("Task", text: $todoItems[todoItemIndex!].todo)
                                        HStack {
                                            if currentTodoItem.importance != 0 {
                                                Text("\(importanceScale[currentTodoItem.importance-1])")
                                                    .foregroundStyle(priorityButtonColor)
                                            }
//                                            if currentTodoItem.dueDate != nil {
//                                                DatePicker("date", selection: $editingDateValue)
//                                                    .frame(alignment: .topLeading)
//                                            }
                                            if currentTodoItem.repeatEvery != nil {
                                                // ADD MENU/PICKER/WTV HERE. PLEASE.
                                            }
                                        }
                                        .containerRelativeFrame(.horizontal, alignment: .leading)
                                        if currentTodoItem.description != nil {
                                            Text(currentTodoItem.description!)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                //creating new items
                if creatingNewTodoItem {
                    HStack {
                        Button {
                            newTodoItem.itemProgress = .completed
                        } label: {
                            Image(systemName: "circle")
                        }
                        .buttonStyle(.borderless)
                        .frame(maxHeight: .infinity, alignment: .topLeading)
                        VStack(alignment: .leading) {
                            TextField("Task", text: $newTodoItem.todo)
                            HStack {
                                if newTodoItem.importance != 0 {
                                    @State var newTodoItemPriorityButtonColor = getPriorityButtonColor(todoItem: newTodoItem)
                                    Button {
                                        if newTodoItem.importance != 3 {
                                            newTodoItem.importance += 1
                                        } else {
                                            newTodoItem.importance = 0
                                        }
                                    } label: {
                                        Text("\(importanceScale[newTodoItem.importance-1])")
                                            .foregroundStyle(newTodoItemPriorityButtonColor)
                                    }
                                } else {
                                    Button {
                                        newTodoItem.importance = 1
                                    } label: {
                                        Text("Set priority")
                                    }
                                }
                                if newTodoItem.dueDate != nil {
                                    DatePicker("Due Date", selection: $newTodoItemDueDate, displayedComponents: [.hourAndMinute, .date])
                                        .datePickerStyle(.graphical)
                                } else {
                                    Button {
                                        newTodoItem.dueDate = Date.now
                                    } label: {
                                        Label("Due Date", systemImage: "calendar")
                                    }
                                }
                                Button {
                                    newTodoItem.dueDate = newTodoItemDueDate
                                    todoItems.append(newTodoItem)
                                    creatingNewTodoItem = false
                                    newTodoItem = ToDoItem(todo: "", itemProgress: .incomplete, importance: 0)
                                    newTodoItemNotes = ""
                                } label: {
                                    Text("Add")
                                }
                            }
                            TextField("Notes", text: $newTodoItemNotes)
                                .onSubmit {
                                    if newTodoItemNotes != "" {
                                        newTodoItem.description = newTodoItemNotes
                                    }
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
                                }
                            }
                        }
                    }
                }
            }
            .listStyle(.plain)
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
    }
}
