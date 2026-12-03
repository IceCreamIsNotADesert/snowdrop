//
//  ChatBubbleView.swift
//  cattodo
//
//  Created by Dhanush  on 27/11/26.
//

import SwiftUI
import ChatBubble

struct ChatBubbleView: View {
    
    @Environment(\.dismiss) var dismissChatWindow
    func dismissAfterDelay() {
        let _ = Timer.scheduledTimer(withTimeInterval: 5, repeats: false) { _ in
            dismissChatWindow()
        }
    }
    
    var body: some View {
        Text(messages[Int.random(in: 0...messages.count-1)])
            .chatBubble(position: .leadingBottom, cornerRadius: 18, color: .green.opacity(0.45))
                .windowResizeBehavior(.disabled)
                .fixedSize()
                .onAppear() {
                    dismissAfterDelay()
                }
    }
}

#Preview {
    ChatBubbleView()
}

