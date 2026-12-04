//
//  ToDoListView.swift
//  cattodo
//
//  Created by Dhanush  on 2/12/26.
//

import SwiftUI
import SwiftPersistence

struct ToDoListView: View {
    
    @State private var visibility: NavigationSplitViewVisibility = .automatic
    @Persistent("todoList") private var todoLists: [TodoList] = [
        TodoList(name: "Personal", icon: "person", color: "blue"),
        TodoList(name: "Work", icon: "briefcase", color: "green")
    ]
    @Persistent("todoItems") private var todoItems: [ToDoItem] = [
        ToDoItem(todo: "Click the + button above to add a new task", doesDateHaveTime: false, itemProgress: ToDoItem.ItemStatus.incomplete, whatList: TodoList(name: "Personal", icon: "person", color: "blue"), importance: 1),
        ToDoItem(todo: "achoo", dueDate: Date.now, doesDateHaveTime: false, itemProgress: ToDoItem.ItemStatus.incomplete, whatList: TodoList(name: "Personal", icon: "person", color: "blue"), importance: 2, repeatEvery: 3600)
    ]
    
    var body: some View {
        NavigationSplitView(columnVisibility: $visibility) {
            List {
                NavigationLink {
                    TodayView()
                } label: {
                    Label("Today", systemImage: "calendar")
                }
                NavigationLink {
                    AllView(todoItems: $todoItems, todoLists: $todoLists)
                } label: {
                    Label("All", systemImage: "list.bullet")
                }
                Section("Lists") {
                    ForEach(todoLists) { todoList in
                        NavigationLink {
                            ListView()
                        } label: {
                            Label("\(todoList.name)", systemImage: todoList.icon)
                        }
                    }
                }
            }
            .navigationTitle("Snowdrop")
        } detail: {
            ContentUnavailableView("Select task from a list", systemImage: "doc.text.image.fill")
        }
    }
}

#Preview {
    ToDoListView()
}
