//
//  PomodoroView.swift
//  cattodo
//
//  Created by Dhanush  on 7/12/26.
//

import SwiftUI
import EventKit
import AppKit

struct PomodoroView: View {
    
    @State private var reminderManager = ReminderManager()
    @State private var currentReminder: EKReminder?
    
    var body: some View {
        Group {
            if reminderManager.authorisationStatus == .fullAccess {
                //timer stuff
                Picker("Task", selection: $currentReminder) {
                    ForEach(reminderManager.reminderLists, id: \.calendarIdentifier) { reminderList in
                        ForEach(reminderManager.reminders, id: \.calendarItemIdentifier) { reminder in
                            if reminder.calendar == reminderList {
                                Text(reminder.title).tag(reminder)
                            }
                        }
                    }
                }
            } else {
                ContentUnavailableView {
                    Label(title: {
                        Text("Access to reminders required")
                    }, icon: {
                        Text("😔")
                            .font(.title)
                    })
                } description: {
                    VStack {
                        Text("This feature requires access to reminders to display and update them.")
                        Text("System Settings > Privacy & Security > Reminders")
                            .font(.footnote)
                    }
                } actions: {
                    VStack {
                        Button {
                            if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security") {
                                NSWorkspace.shared.open(url)
                            }
                        } label: {
                            Label("Open System Settings", systemImage: "gear")
                        }
                        .buttonStyle(.borderedProminent)
                        Button {
                            
                        } label: {
                            Label("Reload", systemImage: "arrow.counterclockwise")
                        }
                        .buttonStyle(.glass)
                    }
                }
            }
        }
        .task {
            reminderManager.checkAuthorisationStatus()
            if reminderManager.authorisationStatus == .notDetermined {
                await reminderManager.requestAccess()
            } else if reminderManager.authorisationStatus == .fullAccess {
                await reminderManager.fetchReminders()
            }
        }
    }
}

#Preview {
    PomodoroView()
}
