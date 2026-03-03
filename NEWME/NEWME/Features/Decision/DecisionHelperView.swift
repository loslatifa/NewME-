//
//  DecisionHelperView.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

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

    var body: some View {
        NavigationStack {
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
                    Button("帮我做决定") {
                        decide()
                    }
                    .disabled(!canDecide)
                }

                if let r = result {
                    Section("建议") {
                        Text("就选：\(r.pick)")
                            .font(.headline)
                        Text(r.reason)
                            .foregroundStyle(.secondary)

                        Button("一键开始 5 分钟") {
                            showingStart5Min = true
                        }
                    }
                }
            }
            .navigationTitle("选择辅助器")
            .sheet(isPresented: $showingStart5Min) {
                NavigationStack {
                    QuickStart5MinView()
                }
            }
        }
    }

    private var canDecide: Bool {
        let aa = a.trimmingCharacters(in: .whitespacesAndNewlines)
        let bb = b.trimmingCharacters(in: .whitespacesAndNewlines)
        if mode == .twoChoices {
            return !aa.isEmpty && !bb.isEmpty
        }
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
        result = (pick, reason)

        let record = DecisionRecord(
            mode: mode,
            options: options,
            result: pick,
            reason: reason
        )
        modelContext.insert(record)
    }
}
