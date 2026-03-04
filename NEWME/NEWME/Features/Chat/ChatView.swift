import SwiftUI

struct ChatView: View {
    @State private var intent: ChatIntent = .soothe
    @State private var input: String = ""
    @State private var messages: [ChatMessage] = [
        ChatMessage(role: .assistant, text: "你好，我在。你想先缓解情绪、帮你开始，还是只是想有人陪你说说？")
    ]

    private let service: AIChatService = LocalAIChatService()
    @State private var show = false

    var body: some View {
        ZStack {
            AnimatedGradientBackground()

            VStack(spacing: 0) {
                header

                List(messages) { m in
                    ChatBubble(message: m)
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)

                composer
            }
        }
        .navigationTitle("聊天")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { show = true }
        .softAppear(show)
    }

    private var header: some View {
        VStack(spacing: 10) {
            Picker("意图", selection: $intent) {
                ForEach(ChatIntent.allCases) { i in
                    Text(i.rawValue).tag(i)
                }
            }
            .pickerStyle(.segmented)
        }
        .padding()
        .background(.thinMaterial)
    }

    private var composer: some View {
        HStack(spacing: 10) {
            TextField("想说点什么…", text: $input, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .lineLimit(1...4)

            Button("发送") {
                Task { await send() }
            }
            .buttonStyle(.borderedProminent)
            .disabled(input.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
        .padding()
        .background(.thinMaterial)
    }

    private func send() async {
        let text = input.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        input = ""

        Haptics.impact(.soft)

        let userMsg = ChatMessage(role: .user, text: text)
        messages.append(userMsg)

        do {
            let reply = try await service.send(intent: intent, messages: messages)
            messages.append(reply)
            Haptics.impact(.light)
        } catch {
            messages.append(ChatMessage(role: .assistant, text: "我这边出了一点问题，但我还在。你可以再说一次，或者先做 2 分钟呼吸。"))
        }
    }
}

private struct ChatBubble: View {
    let message: ChatMessage

    var body: some View {
        HStack {
            if message.role == .assistant {
                bubble
                Spacer(minLength: 40)
            } else {
                Spacer(minLength: 40)
                bubble
            }
        }
        .padding(.vertical, 4)
        .transition(.opacity.combined(with: .move(edge: message.role == .assistant ? .leading : .trailing)))
    }

    private var bubble: some View {
        Text(message.text)
            .padding(12)
            .background(message.role == .assistant ? Color.secondary.opacity(0.15) : Color.accentColor.opacity(0.15))
            .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
