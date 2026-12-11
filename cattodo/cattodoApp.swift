//
//  cattodoApp.swift
//  cattodo
//
//  Created by Dhanush  on 21/11/26.
//

import SwiftUI

@main
struct cattodoApp: App {
    
    @Environment(\.openWindow) private var openWindow

    func snowdropWindowTouchUp() {
        _ = Timer.scheduledTimer(withTimeInterval: 0.01, repeats: false) { _ in
            for window in NSApp.windows {
                if window.identifier == NSUserInterfaceItemIdentifier("Snowdrop") {
                    print("hi snowdrop")
                    window.setFrame(NSRect(x: 200, y: 200, width: 25, height: 25), display: true)
                    window.standardWindowButton(.closeButton)?.isHidden = true
                    window.standardWindowButton(.miniaturizeButton)?.isHidden = true
                    window.standardWindowButton(.zoomButton)?.isHidden = true
                    window.styleMask = .borderless
                    window.level = .floating
                    window.ignoresMouseEvents = false
                    window.acceptsMouseMovedEvents = true
                    window.title = "Snowdrop"
                }
            }
        }
    }
    
    var body: some Scene {
        Window("Snowdrop", id: "Snowdrop") {
            Cat()
                .onAppear() {
                    snowdropWindowTouchUp()
                }
                .containerBackground(.clear, for: .window)
                .windowResizeBehavior(.disabled)
        }
        Window("chatBubble", id: "chatBubble") {
            ChatBubbleView()
                .containerBackground(.clear, for: .window)
        }
        Window("pomodoro", id: "tomato") {
            PomodoroView()
        }
        Window("image", id: "img") {
            ImageThing()
        }
        #if os(macOS)
            Settings {
                SettingsView()
                    .frame(width: 400, height: 600, alignment: .center)
            }
            .windowResizability(.contentSize)
        #endif
    }
}
