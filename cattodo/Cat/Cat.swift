//
//  ContentView.swift
//  cattodo
//
//  Created by Dhanush  on 21/11/26.
//

//ok so i know i made a file called orchestrator but really i ended up putting a lot of orchestrating stuff here too because some stuff needs to be part of a view to work, like .onReceive and wtv cuz its a view modifier

import SwiftUI
internal import Combine
import ChatBubble

struct Cat: View {
    
    var orchestrator = Orchestrator()
    let timer = Timer.publish(every: 0.02, on: .main, in: .common).autoconnect()
    let chatTimer = Timer.publish(every: TimeInterval(Int.random(in: 50...70)), on: .main, in: .common).autoconnect()
    let draggingTimer = Timer.publish(every: TimeInterval(Int.random(in: 120...180)), on: .main, in: .common).autoconnect()
    @Environment(\.openWindow) var openWindow
    @GestureState var isDraggingSnowdrop: Bool = false
    
    var dragSnowdrop: some Gesture {
        WindowDragGesture()
            .updating($isDraggingSnowdrop) { _, state, _ in
                state = true
                print("dragging snowdrop rn")
            }
    }
    
    var body: some View {
        VStack {
            Image("alert")
                .onReceive(timer, perform: { _ in
                    print("tick")
                    for window in NSApp.windows {
                        if window.identifier == NSUserInterfaceItemIdentifier("Snowdrop"){
                            orchestrator.updater(snowdropWindow: window, isDraggingSnowdrop: isDraggingSnowdrop)
                        }
                    }
                    if orchestrator.windowIdToOpen != nil {
                        openWindow(id: orchestrator.windowIdToOpen!)
                    }
                })
                .onReceive(chatTimer, perform: { _ in
                    if !UserDefaults.standard.bool(forKey: "DND"){
                        openWindow(id: "chatBubble")
                        print("=^..^= meow")
                    }
                })
                .onReceive(draggingTimer, perform: { _ in
                    orchestrator.catState.draggingThingsIn = true
                })
                .contextMenu(menuItems: {
                    Button {
                        openWindow(id: "tomato")
                    } label: {
                        Text("Open pomodoro timer")
                    }
                })
                .onHover(perform: { isHovering in
                    orchestrator.catState.hover = isHovering
                })
        }
        .gesture(dragSnowdrop)
        .allowsWindowActivationEvents()
    }
}

