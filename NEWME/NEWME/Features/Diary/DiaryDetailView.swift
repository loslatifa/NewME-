import SwiftUI
import SwiftData

struct DiaryDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var showingDeleteConfirm = false

    let entry: DiaryEntry
    @State private var show = false

    var body: some View {
        ZStack {
            AnimatedGradientBackground()

            List {
                Section("时间") {
                    Text(entry.createdAt.formatted(date: .long, time: .shortened))
                }
                Section("状态") {
                    Text("心情：\(entry.mood)")
                    Text("能量：\(entry.energy)")
                    Text("焦虑：\(entry.anxiety)")
                }
                Section("内容") {
                    Text(entry.text.isEmpty ? "（空）" : entry.text)
                        .foregroundStyle(entry.text.isEmpty ? .secondary : .primary)
                }
            }
            .scrollContentBackground(.hidden)
        }
        .navigationTitle("日记详情")
        .toolbar {
            Button(role: .destructive) {
                showingDeleteConfirm = true
            } label: {
                Image(systemName: "trash")
            }
        }
        .confirmationDialog("删除这条日记？", isPresented: $showingDeleteConfirm) {
            Button("删除", role: .destructive) {
                Haptics.impact(.rigid)
                modelContext.delete(entry)
            }
            Button("取消", role: .cancel) {}
        }
        .onAppear { show = true }
        .softAppear(show)
    }
}
