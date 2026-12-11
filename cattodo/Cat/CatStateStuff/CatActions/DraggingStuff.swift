//
//  draggingStuff.swift
//  cattodo
//
//  Created by Dhanush  on 7/12/26.
//

import SwiftUI
import Foundation
import AppKit
import EventKit
internal import Combine

class DraggingAction {
    
    var direction = NSPoint(x: 1, y: 1)
    var isMoving = true
    var isDragging = false
    
    func windowOpeningDecider(catState: CatState) -> String? {
        var windowId: String? = nil
        for window in NSApp.windows {
            if window.identifier == NSUserInterfaceItemIdentifier("Snowdrop") {
                if !NSPointInRect(NSPoint(x: window.frame.origin.x+100, y: window.frame.origin.y), NSScreen.main!.visibleFrame) {
                    if catState.isFocusing {
                        windowId = "img"
                    } else {
                        windowId = Bool.random() ? "img" : "tomato"
                    }
                }
            }
        }
        for window in NSApp.windows {
            if window.identifier == NSUserInterfaceItemIdentifier("tomato") {
                windowId = nil
            }
        }
        return windowId
    }
    
    func draggingStuffIn(window: NSWindow, catState: CatState, isStateUpdated: Bool) {
        if isStateUpdated {
            print("variables set.")
            isMoving = true
            isDragging = false
        }
        if isMoving {
            print("moving offscreen!")
            if NSPointInRect(NSPoint(x: window.frame.origin.x+100, y: window.frame.origin.y), NSScreen.main!.visibleFrame) {
                window.setFrameOrigin(
                    NSPoint(
                        x: window.frame.origin.x-1,
                        y: window.frame.origin.y
                    )
                )
            } else {
                isMoving = false
                isDragging = true
            }
        }
        if isDragging {
            print("dragging window in!")
            window.setFrameOrigin(
                NSPoint(
                    x: window.frame.origin.x + 1,
                    y: window.frame.origin.y
                )
            )
            for aWindow in NSApp.windows {
                if catState.isFocusing {
                    if aWindow.identifier == NSUserInterfaceItemIdentifier("img") {
                        aWindow.setFrameOrigin(window.frame.origin)
                        aWindow.level = .modalPanel
                    }
                } else if aWindow.identifier == NSUserInterfaceItemIdentifier("tomato") || aWindow.identifier == NSUserInterfaceItemIdentifier("img") {
                    aWindow.setFrameOrigin(window.frame.origin)
                }
            }
            if window.frame.origin == NSPoint(x: 1010, y: 210) {
                isDragging = false
                isMoving = false
            }
        }
        print("isMoving: \(isMoving)")
        print("isDragging: \(isDragging)")
    }
}
