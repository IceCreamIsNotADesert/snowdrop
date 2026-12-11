//
//  ReminderManager.swift
//  cattodo
//
//  Created by Dhanush  on 8/12/26.
//

import Foundation
import EventKit

class ReminderManager {
    
    private let eventStore = EKEventStore()
    
    var reminders: [EKReminder] = []
    var reminderListsAsSet: Set<EKCalendar> = []
    var reminderLists: [EKCalendar] = []
    var authorisationStatus: EKAuthorizationStatus = .notDetermined
    var errorMessage: String?
    var isLoading: Bool = false
    
    var eventStoreAccess: EKEventStore { eventStore }
    
    func fetchReminders() async {
        isLoading = true
        
        let predicate: NSPredicate = eventStore.predicateForIncompleteReminders(withDueDateStarting: nil, ending: nil, calendars: nil)
        
        let fetchedReminders: [EKReminder] = await withCheckedContinuation { continuation in
            eventStore.fetchReminders(matching: predicate) { reminders in
                continuation.resume(returning: reminders ?? [])
            }
        }
        
        reminders = fetchedReminders.sorted { first, second in
            let firstDate = first.dueDateComponents?.date
            let secondDate = second.dueDateComponents?.date
            
            switch(firstDate, secondDate) {
            // sort by duedate where both have duedates
            case let (a?, b?):
                return a < b
            // sort by duedate where only one has duedates
            case (_?,nil):
                return true
            case (nil, _?):
                return false
            //sort in alphabetical order
            case (nil, nil):
                return first.title ?? "" < second.title ?? ""
            //sort by creation date
//            case (nil, nil):
//                return first.creationDate! < second.creationDate!
            }
        }
        
       isLoading = false
        
        //add lists
        for reminder in reminders {
            reminderListsAsSet.insert(reminder.calendar)
        }
        
        reminderLists = Array(reminderLists)
        
    }
    
    func requestAccess() async {
        do {
            let granted = try await eventStore.requestFullAccessToReminders()
            
            if granted {
                authorisationStatus = .fullAccess
                await fetchReminders()
            } else {
                authorisationStatus = .denied
                errorMessage = "Access to reminders was denied"
            }
        } catch {
            errorMessage = "Failed to request access \(error.localizedDescription)"
        }
    }
    
    func checkAuthorisationStatus() {
        authorisationStatus = EKEventStore.authorizationStatus(for: .reminder)
    }
    
    func toggleComplete(_ reminder: EKReminder) async -> Bool {
        reminder.isCompleted = !reminder.isCompleted
        do {
            try eventStore.save(reminder, commit: true)
            await fetchReminders()
            return true
        } catch {
            errorMessage = "Failed to update reminder."
            return false
        }
    }
}
