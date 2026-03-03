//
//  BottleView.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import SwiftUI

struct BottleView: View {
    @State private var moodTag: String = ""
    @State private var text: String = ""
    @State private var picked: Bottle?
    @State private var isBusy = false
    @State private var alert: String?

    private let service: BottleService = LocalBottleService()

    var body: some View {
        List {
            Section("扔一个漂流瓶（匿名）") {
                TextField("心情标签（可选）", text: $moodTag)
                TextEditor(text: $text)
                    .frame(minHeight: 120)

                Button("扔出去") {
                    Task { await throwBottle() }
                }
                .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || isBusy)
            }

            Section("捞一个漂流瓶") {
                Button("随机捞一个") {
                    Task { await pickBottle() }
                }
                .disabled(isBusy)

                if let b = picked {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(b.createdAt.formatted(date: .abbreviated, time: .shortened))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        if let tag = b.moodTag, !tag.isEmpty {
                            Text("#\(tag)")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Text(b.text)
                    }
                    Button(role: .destructive) {
                        alert = "V1 先做本地演示：举报/拉黑会在接入 Firebase 后上线。"
                    } label: {
                        Text("举报/拉黑")
                    }
                } else {
                    Text("还没有捞到瓶子。")
                        .foregroundStyle(.secondary)
                }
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
    }

    private func throwBottle() async {
        isBusy = true
        defer { isBusy = false }
        do {
            try await service.throwBottle(text: text.trimmingCharacters(in: .whitespacesAndNewlines), moodTag: moodTag.trimmingCharacters(in: .whitespacesAndNewlines))
            text = ""
            moodTag = ""
            alert = "你的漂流瓶已经扔出去了。谢谢你表达自己。"
        } catch {
            alert = "扔瓶子失败了，请稍后再试。"
        }
    }

    private func pickBottle() async {
        isBusy = true
        defer { isBusy = false }
        do {
            picked = try await service.pickBottle()
        } catch {
            alert = "捞瓶子失败了，请稍后再试。"
        }
    }
}
