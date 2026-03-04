import SwiftUI
import SwiftData

struct DecisionHelperView: View {
    @Environment(\.modelContext) private var modelContext

    @State private var mode: DecisionMode = .twoChoices
    @State private var a: String = ""
    @State private var b: String = ""
    @State private var c: String = ""

    @State private var result: (pick: String, reason: String)?
    @State private var showingStart5Min = false
    @State private var show = false

    var body: some View {
        NavigationStack {
            ZStack {
                AnimatedGradientBackground()

                Form {
                    Section("模式") {
                        Picker("模式", selection: $mode) {
                            ForEach(DecisionMode.allCases) { m in
                                Text(m.title).tag(m)
                            }
                        }
                        .pickerStyle(.segmented)
                    }

                    Section("选项") {
                        TextField("选项 A", text: $a)
                        TextField("选项 B", text: $b)
                        if mode == .threeChoices {
                            TextField("选项 C", text: $c)
                        }
                    }

                    Section {
                        NMPrimaryButton(title: "帮我做决定", systemImage: "shuffle", isEnabled: canDecide) {
                            decide()
                        }
                    }

                    if let r = result {
                        Section("建议") {
                            Text("就选：\(r.pick)")
                                .font(.headline)
                            Text(r.reason)
                                .foregroundStyle(.secondary)

                            NMSecondaryButton(title: "一键开始 5 分钟", systemImage: "bolt.fill") {
                                showingStart5Min = true
                            }
                        }
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("选择辅助器")
            .sheet(isPresented: $showingStart5Min) {
                NavigationStack { QuickStart5MinView() }
            }
            .onAppear { show = true }
            .softAppear(show)
        }
    }

    private var canDecide: Bool {
        let aa = a.trimmingCharacters(in: .whitespacesAndNewlines)
        let bb = b.trimmingCharacters(in: .whitespacesAndNewlines)
        if mode == .twoChoices { return !aa.isEmpty && !bb.isEmpty }
        let cc = c.trimmingCharacters(in: .whitespacesAndNewlines)
        return !aa.isEmpty && !bb.isEmpty && !cc.isEmpty
    }

    private func decide() {
        let options: [String] = {
            switch mode {
            case .twoChoices: return [a, b]
            case .threeChoices: return [a, b, c]
            }
        }()
        .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }

        let (pick, reason) = DecisionEngine.decide(mode: mode, options: options)
        withAnimation(.spring(response: 0.40, dampingFraction: 0.85)) {
            result = (pick, reason)
        }
        Haptics.impact(.light)

        modelContext.insert(DecisionRecord(mode: mode, options: options, result: pick, reason: reason))
    }
}
