import SwiftUI
import SwiftData

struct TimerOutcomeView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    let session: TimerSession
    let onDone: () -> Void

    @State private var selected: TimerOutcome = .partial
    @State private var note: String = ""
    @State private var show = false

    var body: some View {
        ZStack {
            AnimatedGradientBackground()

            Form {
                Section("你这次的状态更接近哪一种？（都算成功）") {
                    Picker("结果", selection: $selected) {
                        ForEach(TimerOutcome.allCases) { o in
                            Text(o.title).tag(o)
                        }
                    }
                    .pickerStyle(.inline)
                }

                Section("支持与鼓励") {
                    Text(selected.supportiveMessage)
                }

                Section("一句话（可不写）") {
                    TextEditor(text: $note)
                        .frame(minHeight: 90)
                }

                Section {
                    PrimaryButton(title: "保存并返回", systemImage: "checkmark") {
                        session.outcome = selected
                        session.note = note
                        session.endedAt = session.endedAt ?? Date()
                        Haptics.impact(.medium)
                        dismiss()
                        onDone()
                    }
                }
            }
            .scrollContentBackground(.hidden)
        }
        .navigationTitle("结束记录")
        .onAppear {
            if let existing = session.outcome {
                selected = existing
            }
            note = session.note
            show = true
        }
        .softAppear(show)
    }
}
