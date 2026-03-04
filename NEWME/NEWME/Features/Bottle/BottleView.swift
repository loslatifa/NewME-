import SwiftUI

struct BottleView: View {
    @State private var moodTag: String = ""
    @State private var text: String = ""
    @State private var picked: Bottle?
    @State private var isBusy = false
    @State private var alert: String?
    @State private var show = false

    private let service: BottleService = LocalBottleService()

    var body: some View {
        ZStack {
            AnimatedGradientBackground()

            ScrollView {
                VStack(spacing: 14) {
                    NMGlassCard {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("扔一个漂流瓶（匿名）")
                                .font(.headline)

                            TextField("心情标签（可选）", text: $moodTag)
                                .textFieldStyle(.roundedBorder)

                            TextEditor(text: $text)
                                .frame(minHeight: 120)
                                .padding(8)
                                .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))

                            NMPrimaryButton(
                                title: isBusy ? "正在扔出…" : "扔出去",
                                systemImage: "paperplane.fill",
                                isEnabled: !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isBusy
                            ) {
                                Task { await throwBottle() }
                            }
                        }
                    }

                    NMGlassCard {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text("捞一个漂流瓶")
                                    .font(.headline)
                                Spacer()
                                NMIconChipButton(title: "随机", systemImage: "sparkles") {
                                    Task { await pickBottle() }
                                }
                                .disabled(isBusy)
                            }

                            if let b = picked {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text(b.createdAt.formatted(date: .abbreviated, time: .shortened))
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                    if let tag = b.moodTag, !tag.isEmpty {
                                        Text("#\(tag)")
                                            .font(.caption.weight(.semibold))
                                            .foregroundStyle(.secondary)
                                    }
                                    Text(b.text)
                                }
                                NMSecondaryButton(title: "举报/拉黑", systemImage: "exclamationmark.triangle.fill") {
                                    alert = "V1 先做本地演示：举报/拉黑会在接入 Firebase 后上线。"
                                }
                            } else {
                                Text("还没有捞到瓶子。")
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)
                .padding(.bottom, 28)
            }
        }
        .navigationTitle("漂流瓶")
        .overlay {
            if isBusy {
                ProgressView()
            }
        }
        .alert("提示", isPresented: Binding(get: { alert != nil }, set: { _ in alert = nil })) {
            Button("好的") {}
        } message: {
            Text(alert ?? "")
        }
        .onAppear { show = true }
        .softAppear(show)
    }

    private func throwBottle() async {
        isBusy = true
        defer { isBusy = false }
        do {
            try await service.throwBottle(
                text: text.trimmingCharacters(in: .whitespacesAndNewlines),
                moodTag: moodTag.trimmingCharacters(in: .whitespacesAndNewlines)
            )
            text = ""
            moodTag = ""
            alert = "你的漂流瓶已经扔出去了。谢谢你表达自己。"
            NMHaptics.impact(.medium)
        } catch {
            alert = "扔瓶子失败了，请稍后再试。"
        }
    }

    private func pickBottle() async {
        isBusy = true
        defer { isBusy = false }
        do {
            picked = try await service.pickBottle()
            NMHaptics.impact(.light)
        } catch {
            alert = "捞瓶子失败了，请稍后再试。"
        }
    }
}
