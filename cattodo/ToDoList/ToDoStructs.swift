//
//  StructsNWtv.swift
//  cattodo
//
//  Created by Dhanush  on 2/12/26.
//

import SwiftUI

enum SortBy: String, CaseIterable, Identifiable {
    case name, dateAdded, importance
    var id: Self { self }
}

struct TodoList: Identifiable, Hashable, Codable {
    var id = UUID()
    var name: String
    var icon: String
    var color: String
}

struct Tag: Identifiable, Hashable, Codable {
    var id = UUID()
    var tagName: String
}

struct ToDoItem: Identifiable, Hashable, Codable {
    
    enum ItemStatus: Equatable, Codable, Hashable {
        case incomplete, inProgress, completed
    }
    
    var dateCreated = Date.now
    var id = UUID()
    var todo: String
    var dueDate: Date? = nil
    var doesDateHaveTime: Bool
    var itemProgress: ItemStatus
    var subTodos: [ToDoItem]?
    var whatList: TodoList
    var importance: Int
    var repeatEvery: TimeInterval?
    var tags: [Tag]?
    var description: String?
    var deletedDate: Date?
}
