//
//  SettingsView.swift
//  cattodo
//
//  Created by Dhanush  on 25/11/26.
//

import SwiftUI

struct SettingsView: View {
    
    enum ReminderApps: String, CaseIterable {
        case reminders, special
    }
    
    @AppStorage("ReminderApp") private var reminderApp: ReminderApps = .reminders
    @AppStorage("DND") private var DND = false
    @State private var menuText = "Choose"
    
    var body: some View {
        NavigationStack{
            List {
                Toggle("DND", isOn: $DND)
                    .toggleStyle(.switch)
                HStack{
                }
            }
            .navigationTitle("Settings")
            .listStyle(.bordered)
        }
    }
}

#Preview {
    SettingsView()
}
