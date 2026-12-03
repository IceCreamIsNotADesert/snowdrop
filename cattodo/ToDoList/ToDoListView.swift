//
//  ToDoListView.swift
//  cattodo
//
//  Created by Dhanush  on 2/12/26.
//

import SwiftUI
import SwiftPersistence

struct ToDoListView: View {
    
    @State private var visibility: NavigationSplitViewVisibility = .detailOnly
    @Persistent("todoList") private var todoLists: [TodoList] = [
        TodoList(name: "Personal", icon: "person"),
        TodoList(name: "Work", icon: "briefcase")
    ]
    @Persistent("todoItems") private var todoItems: [ToDoItem] = [
        ToDoItem(todo: "Click the + button above to add a new task", itemProgress: ToDoItem.ItemStatus.incomplete, list: TodoList(name: "Personal", icon: "person"), importance: 1)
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
                    AllView(todoItems: $todoItems)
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
        } content: {
            ContentUnavailableView("Select a list from the sidebar", systemImage: "doc.text.image.fill")
        } detail: {
            ContentUnavailableView("Select task from a list", systemImage: "doc.text.image.fill")
        }
    }
}

#Preview {
    ToDoListView()
}
