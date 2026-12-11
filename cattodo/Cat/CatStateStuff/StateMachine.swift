//
//  StateMachine.swift
//  cattodo
//
//  Created by Dhanush  on 22/11/26.
//

import Foundation

//pick out what the cat is doing
//the cat likes to eat blueberries btw
class StateMachine {
    var isUpdated: Bool = true
    var timer: Int = 0
    var isTimerOn: Bool = false
    
    func getUpdatedState(catState: CatState) -> CatActions {
        print("getting state")
        print("timer is at \(timer)")
        let currentAction = catState.catAction
        var newAction = currentAction
        
        if catState.draggingThingsIn {
            if currentAction != .draggingStuff {
                newAction = .draggingStuff
                isTimerOn = true
                timer = 1000
            }
        } else if catState.beingDragged {
            print("being dragged")
            if currentAction != .pickedUp {
                print("pickedup snowdrop")
                newAction = .pickedUp
                isTimerOn = false
                timer = 0
            }
        } else if UserDefaults.standard.bool(forKey: "DND") {
            newAction = .idle
            isTimerOn = false
            timer = 0
        } else if catState.hover {
            if currentAction != .petting {
                newAction = .petting
                isTimerOn = false
                timer = 0
            }
        } else if isTimerOn {
            if timer > 0 {
                isTimerOn = true
                timer += -1
                print("timer on")
                return currentAction
            } else {
                print("timer off")
                isTimerOn = false
                timer = 0
            }
        } else {
            var action = catState.catAction
            if Bool.random() {
                action = .walking
            } else {
                action = .idle
            }
            if action != currentAction {
                newAction = action
                isTimerOn = true
                isUpdated = true
                timer = Int.random(in: 100...120)
                print("timer set to\(timer)")
            }
        }
        if newAction != currentAction {
            print("state updated")
            isUpdated = true
        } else {
            print("state not updated yet")
        }
        print("timer check: \(isTimerOn)")
        print("timer is at \(timer)")
        return newAction
    }
}
