//
//  AIChatService.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import Foundation

struct ChatMessage: Identifiable, Equatable {
    enum Role: String {
        case user, assistant, system
    }

    let id: UUID
    let role: Role
    let text: String
    let createdAt: Date

    init(id: UUID = UUID(), role: Role, text: String, createdAt: Date = Date()) {
        self.id = id
        self.role = role
        self.text = text
        self.createdAt = createdAt
    }
}

enum ChatIntent: String, CaseIterable, Identifiable {
    case soothe = "缓解情绪"
    case start = "帮我开始"
    case talk  = "陪我聊聊"

    var id: String { rawValue }
}

protocol AIChatService {
    func send(intent: ChatIntent, messages: [ChatMessage]) async throws -> ChatMessage
}

/// Local stub: works without Firebase/Functions.
final class LocalAIChatService: AIChatService {
    func send(intent: ChatIntent, messages: [ChatMessage]) async throws -> ChatMessage {
        let lastUser = messages.last(where: { $0.role == .user })?.text ?? ""
        let reply: String
        switch intent {
        case .soothe:
            reply = "我在。你愿意说说现在最难受的点是什么吗？如果你想先缓一缓，我们也可以做一个 2 分钟的呼吸。你刚刚说的是：\(lastUser)"
        case .start:
            reply = "我们把目标缩到最小：接下来只做 5 分钟。你想从哪一步开始？（例如：打开文档/写标题/整理桌面）你刚刚说：\(lastUser)"
        case .talk:
            reply = "我在这里陪你。你现在更想被理解，还是更想一起找一个小小的解决办法？你刚刚说：\(lastUser)"
        }
        return ChatMessage(role: .assistant, text: reply)
    }
}
