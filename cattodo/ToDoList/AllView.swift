//
//  AllView.swift
//  cattodo
//
//  Created by Dhanush  on 2/12/26.
//

import SwiftUI
internal import Combine

struct AllView: View {
    
    let importanceScale = ["Low", "Medium", "High"]
    @Binding var todoItems: [ToDoItem]
    @Binding var todoLists: [TodoList]
    @State private var areCompletedTodoItemsVisible = false
    @State private var completedTasks: [ToDoItem] = []
    @State private var creatingNewTodoItem = false
    @State var newTodoItem = ToDoItem(todo: "", doesDateHaveTime: false, itemProgress: .incomplete, whatList: TodoList(name: "newList", icon: "plus", color: ".blue"), importance: 0)
    @State private var newTodoItemNotes = ""
    @State private var newTodoItemDueDate = Date.now
    @State private var sortOption: SortBy = .dateAdded
    @State private var areSortOptionsReversed = false
    @State private var sortButtonSelected = 1
    var sortedTodoItems: [ToDoItem] {
        switch sortOption {
        case .name:
            return todoItems.sorted {$0.todo < $1.todo}
        case .dateAdded:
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
    func removeRows(at offsets: IndexSet) {
        todoItems.remove(atOffsets: offsets)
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
                ForEach((areSortOptionsReversed ? sortedTodoItems.reversed() : sortedTodoItems)) { currentTodoItem in
                    if currentTodoItem.itemProgress != .completed {
                        let dateFormatter: DateFormatter = {
                            let formatter = DateFormatter()
                            formatter.dateStyle = .short
                            if currentTodoItem.doesDateHaveTime != true {
                                formatter.timeStyle = .none
                            } else {
                                formatter.timeStyle = .short
                            }
                            return formatter
                        }()
                        if let _ = todoItems.firstIndex(where: {$0.id == currentTodoItem.id}) {
                            @State var buttonSymbol = getButtonSymbol(todoItem: currentTodoItem)
                            let todoItemIndex = todoItems.firstIndex(where: {$0.id == currentTodoItem.id})
                            @State var priorityButtonColor = getPriorityButtonColor(todoItem: currentTodoItem)
                            VStack {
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
                                            Picker(selection: $todoItems[todoItemIndex!].whatList) {
                                                ForEach(todoLists) { todoList in
                                                    VStack {
                                                        Image(systemName: todoList.icon)
                                                        Text("\(todoList.name)")
                                                    }.tag(todoList)
                                                }
                                            } label: {
                                                HStack {
                                                }
                                            }
                                            .pickerStyle(.menu)
                                            .frame(maxWidth: 150, alignment: .leading)
                                            if currentTodoItem.importance != 0 {
                                                Text("\(importanceScale[currentTodoItem.importance-1])")
                                                    .foregroundStyle(priorityButtonColor)
                                            }
                                            if currentTodoItem.dueDate != nil {
                                                if let datePickerBindingValue: Binding<Date> = Binding($todoItems[todoItemIndex!].dueDate) {
                                                    DatePicker(selection: datePickerBindingValue, displayedComponents: currentTodoItem.doesDateHaveTime ? [.date, .hourAndMinute] : .date) {
                                                        Image(systemName: "calendar")
                                                    }
                                                    .frame(width: .leastNonzeroMagnitude, alignment: .leading)
                                                    .datePickerStyle(.field)
                                                }
                                            }
                                            if currentTodoItem.repeatEvery != nil {
                                                // ADD MENU/PICKER/WTV HERE. PLEASE.
                                            }
                                            Spacer()
                                        }
                                        .containerRelativeFrame(.horizontal, alignment: .leading)
                                        if currentTodoItem.description != nil {
                                            Text(currentTodoItem.description!)
                                        }
                                        //subtasks
                                        if currentTodoItem.subTodos != nil {
                                        }
                                    }
                                }
                            }
                            .onAppear() {
                                dateFormatter.dateStyle = .medium
                                if currentTodoItem.doesDateHaveTime != true {
                                    dateFormatter.timeStyle = .none
                                } else {
                                    dateFormatter.timeStyle = .short
                                }
                            }
                        }
                    }
                }
                .onDelete(perform: removeRows)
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
                                Picker(selection: $newTodoItem.whatList, label: Text("List")) {
                                    ForEach(todoLists) { todoList in
                                        Text("\(todoList.name)").tag(todoList)
                                    }
                                }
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
                                    DatePicker(selection: $newTodoItemDueDate, displayedComponents: [.date]) {}
                                        .datePickerStyle(.graphical)
                                    if newTodoItem.doesDateHaveTime == true {
                                        DatePicker(selection: $newTodoItemDueDate, displayedComponents: .hourAndMinute) {}
                                            .datePickerStyle(.stepperField)
                                    } else {
                                        Button {
                                            newTodoItem.doesDateHaveTime = true
                                        } label: {
                                            Label("Time", systemImage: "clock")
                                        }
                                    }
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
                                    newTodoItem = ToDoItem(todo: "", doesDateHaveTime: false, itemProgress: .incomplete, whatList: TodoList(name: "newList", icon: "plus", color: ".blue"), importance: 0)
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
                    ForEach(areSortOptionsReversed ? sortedTodoItems.reversed() : sortedTodoItems) { currentTodoItem in
                        if currentTodoItem.itemProgress == .completed {
                                let dateFormatter: DateFormatter = {
                                    let formatter = DateFormatter()
                                    formatter.dateStyle = .short
                                    if currentTodoItem.doesDateHaveTime != true {
                                        formatter.timeStyle = .none
                                    } else {
                                        formatter.timeStyle = .short
                                    }
                                    return formatter
                                }()
                                if let _ = todoItems.firstIndex(where: {$0.id == currentTodoItem.id}) {
                                    @State var buttonSymbol = getButtonSymbol(todoItem: currentTodoItem)
                                    let todoItemIndex = todoItems.firstIndex(where: {$0.id == currentTodoItem.id})
                                    @State var priorityButtonColor = getPriorityButtonColor(todoItem: currentTodoItem)
                                    VStack {
                                        HStack {
                                            Button {
                                                todoItems[todoItemIndex!].itemProgress = .incomplete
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
                                                    if currentTodoItem.dueDate != nil {
                                                        if let datePickerBindingValue: Binding<Date> = Binding($todoItems[todoItemIndex!].dueDate) {
                                                            DatePicker(selection: datePickerBindingValue, displayedComponents: currentTodoItem.doesDateHaveTime ? [.date, .hourAndMinute] : .date) {
                                                                Image(systemName: "calendar")
                                                            }
                                                            .frame(width: .leastNonzeroMagnitude, alignment: .leading)
                                                            .datePickerStyle(.field)
                                                        }
                                                    }
                                                    if currentTodoItem.repeatEvery != nil {
                                                        // ADD MENU/PICKER/WTV HERE. PLEASE.
                                                    }
                                                    Spacer()
                                                }
                                                .containerRelativeFrame(.horizontal, alignment: .leading)
                                                if currentTodoItem.description != nil {
                                                    Text(currentTodoItem.description!)
                                                }
                                            }
                                        }
                                    }
                                    .onAppear() {
                                        dateFormatter.dateStyle = .medium
                                        if currentTodoItem.doesDateHaveTime != true {
                                            dateFormatter.timeStyle = .none
                                        } else {
                                            dateFormatter.timeStyle = .short
                                        }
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
                Section("Sort by") {
                    Button {
                        sortOption = .name
                        sortButtonSelected = 1
                        areSortOptionsReversed.toggle()
                    } label: {
                        HStack {
                            if sortButtonSelected == 1 {
                                Image(systemName: areSortOptionsReversed ? "arrow.up" : "arrow.down")
                            }
                            Text("Sort by name")
                        }
                    }
                    Button {
                        sortOption = .name
                        sortButtonSelected = 2
                        areSortOptionsReversed.toggle()
                    } label: {
                        HStack {
                            if sortButtonSelected == 2 {
                                Image(systemName: areSortOptionsReversed ? "arrow.up" : "arrow.down")
                            }
                            Text("Sort by date created")
                        }
                    }
                    Button {
                        sortOption = .name
                        sortButtonSelected = 3
                        areSortOptionsReversed.toggle()
                    } label: {
                        HStack {
                            if sortButtonSelected == 3 {
                                Image(systemName: areSortOptionsReversed ? "arrow.up" : "arrow.down")
                            }
                            Text("Sort by priority")
                        }
                    }
                }
//                Picker (selection: $sortOption) {
//                    ForEach(SortBy.allCases) { sortByOption in
//                        Text("Sort by \(sortByOption.rawValue)").tag(sortByOption)
//                    }
//                } label: {
//                    HStack {
//                        Image(systemName: "arrow.up.arrow.down")
//                        Text("Sort by")
//                    }
//                }
//                .pickerStyle(.inline)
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
