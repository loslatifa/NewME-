import SwiftUI
import SwiftData

struct DiaryNewView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    @State private var mood: Int = 0
    @State private var energy: Int = 1
    @State private var anxiety: Int = 1
    @State private var text: String = ""
    @State private var show = false

    var body: some View {
        ZStack {
            AnimatedGradientBackground()

            Form {
                Section("今天的状态（轻量记录即可）") {
                    Stepper("心情：\(mood)", value: $mood, in: -2...2)
                    Stepper("能量：\(energy)", value: $energy, in: 0...2)
                    Stepper("焦虑：\(anxiety)", value: $anxiety, in: 0...2)
                }
                Section("一句话（可不写）") {
                    TextEditor(text: $text)
                        .frame(minHeight: 120)
                }
            }
            .scrollContentBackground(.hidden)
        }
        .navigationTitle("新日记")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("取消") { dismiss() }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("保存") {
                    let entry = DiaryEntry(mood: mood, energy: energy, anxiety: anxiety, text: text)
                    modelContext.insert(entry)
                    Haptics.impact(.medium)
                    dismiss()
                }
            }
        }
        .onAppear { show = true }
        .softAppear(show)
    }
}
