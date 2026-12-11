//
//  Orchestrator.swift
//  cattodo
//
//  Created by Dhanush  on 23/11/26.
//

import Foundation
import AppKit
import SwiftUI
internal import Combine

class Orchestrator {
    
    var catState = CatState(catAction: .idle)
    private let stateMachine = StateMachine()
    private let walkAction = WalkAction()
    private let draggingAction = DraggingAction()
    var isSnowdropSpeaking: Bool = false
    var snowdropWindowOrigin = NSPoint(x: 0, y: 0)
    var windowIdToOpen: String?
    
    @objc func updater(snowdropWindow: NSWindow?, isDraggingSnowdrop: Bool) {
        if isDraggingSnowdrop {
            catState.beingDragged = true
        } else {
            catState.beingDragged = false
        }
        
        for window in NSApp.windows {
            if window.identifier == NSUserInterfaceItemIdentifier("Snowdrop") {
                snowdropWindowOrigin.x = window.frame.origin.x
                snowdropWindowOrigin.y = window.frame.origin.y
            }
            if window.identifier == NSUserInterfaceItemIdentifier("chatBubble") {
                window.standardWindowButton(.closeButton)?.isHidden = true
                window.standardWindowButton(.miniaturizeButton)?.isHidden = true
                window.standardWindowButton(.zoomButton)?.isHidden = true
                window.styleMask = .borderless
                window.level = .floating
                window.minSize = window.contentMinSize
                window.setFrameOrigin(NSPoint(
                    x: snowdropWindowOrigin.x+177,
                    y: snowdropWindowOrigin.y+167))
                isSnowdropSpeaking = true
            } else {
                isSnowdropSpeaking = false
            }
        }
        
        //new action
        catState.catAction = stateMachine.getUpdatedState(catState: catState)
        print("state is \(catState.catAction)")
        
        //move.
        if catState.catAction == .walking {
            walkAction.move(window: snowdropWindow!, isStateUpdated: stateMachine.isUpdated)
        }
        
        //drag.
        if catState.catAction == .draggingStuff {
            draggingAction.draggingStuffIn(window: snowdropWindow!, catState: catState, isStateUpdated: stateMachine.isUpdated)
            if draggingAction.windowOpeningDecider(catState: catState) != nil {
                windowIdToOpen = draggingAction.windowOpeningDecider(catState: catState)
            } else {
                windowIdToOpen = nil
            }
        }
        catState.draggingThingsIn = false
        
        //reset
        stateMachine.isUpdated = false
    }
}
