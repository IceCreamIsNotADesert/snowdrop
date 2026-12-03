//
//  Walk.swift
//  cattodo
//
//  Created by Dhanush  on 23/11/26.
//

import Foundation
import AppKit

class WalkAction {
    private var direction = NSPoint(x: 1, y: 1)
    
    private func getDirection(window: NSWindow) {
        print("getting direction")
        
        if !NSPointInRect(window.frame.origin, NSScreen.main!.visibleFrame) {
            print("moving toward a point near centre")
            direction = NSPoint(
                x: 735-window.frame.origin.x < 0 ? -1 : 1 ,
                y: 478-window.frame.origin.y < 0 ? -1 : 1
            )
        } else {
            print("getting random direction")
            var x = Int.random(in: -1...1)
            var y = Int.random(in: -1...1)
            if x == 0 && y == 0 {
                if Bool.random() {
                    x = Bool.random() ? -1 : 1
                } else {
                    y = Bool.random() ? -1 : 1
                }
            }
            direction = NSPoint(x: x, y: y)
        }
    }
    
    func move(window: NSWindow, isStateUpdated: Bool) {
        //gotta convert cgpoint to nspoint cuz like idk actually its rlly weird that theres two points
        print("MOVEEEE WATCH OUTTTTT IM MOVING")
        let origin = NSPoint(x: window.frame.origin.x, y: window.frame.origin.y)
        var destination = origin
        
        if isStateUpdated {
            getDirection(window: window)
            print("gotten random direction to move in")
        } else {
            print("moving in same direction")
        }
        
        destination = NSPoint(
            x: origin.x + direction.x,
            y: origin.y + direction.y
        )
        
        window.setFrameOrigin(destination)
    }
}
