//
//  StructsNWtv.swift
//  cattodo
//
//  Created by Dhanush  on 2/12/26.
//

import SwiftUI

struct TodoList: Identifiable, Hashable, Codable {
    var id = UUID()
    var name: String
    var icon: String
}

struct ToDoItem: Identifiable, Hashable, Codable {
    
    enum ItemStatus: Equatable, Codable, Hashable {
        case incomplete, inProgress, completed
    }
    
    var id = UUID()
    var todo: String
    var dueDate: Date?
    var itemProgress: ItemStatus
    var subTodos: [ToDoItem]?
    var list: TodoList?
    var importance: Int
    var repeatEvery: String?
    var tags: [String]?
    var description: String?
    var deletedDate: Date?
}
