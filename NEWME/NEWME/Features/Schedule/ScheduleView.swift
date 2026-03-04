//
//  TimerStartView.swift  (建议改名：ScheduleView.swift)
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import SwiftUI
import SwiftData
import Combine

struct ScheduleView: View {
    @Environment(\.modelContext) private var modelContext

    // MARK: - Lightweight schedule (V1)
    @State private var todayTasks: [String] = ["维持：喝水/吃饭", "重要：推进一小步", "可选：整理 5 分钟"]
    @State private var newTaskText: String = ""

    @State private var selectedMinutes: Int = 10
    @State private var isRunning = false
    @State private var remainingSec: Int = 10 * 60

    @State private var session: TimerSession?
    @State private var showingOutcomeSheet = false

    private let options = [2, 5, 10, 25]

    @State private var show = false

    var body: some View {
        NavigationStack {
            ZStack {
                AnimatedGradientBackground()

                ScrollView {
                    VStack(spacing: 14) {
                        GlassCard {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("今日日程")
                                    .font(.system(size: 28, weight: .bold, design: .rounded))
                                Text("先安排，再开始。做一点也算进步。")
                                    .foregroundStyle(.secondary)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }

                        GlassCard {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    Text("今天三件事")
                                        .font(.headline)
                                    Spacer()
                                    Text("(可随时调整)")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }

                                ForEach(todayTasks.indices, id: \.self) { idx in
                                    HStack(spacing: 10) {
                                        Image(systemName: "circle")
                                            .foregroundStyle(.secondary)
                                        Text(todayTasks[idx])
                                        Spacer()
                                        Button(role: .destructive) {
                                            withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                                                todayTasks.remove(at: idx)
                                            }
                                            Haptics.impact(.light)
                                        } label: {
                                            Image(systemName: "xmark.circle.fill")
                                                .foregroundStyle(.secondary)
                                        }
                                        .buttonStyle(.plain)
                                    }
                                    .padding(.vertical, 6)
                                }

                                HStack(spacing: 10) {
                                    TextField("新增一条（日程越小越好）", text: $newTaskText)
                                        .textFieldStyle(.roundedBorder)
                                    Button {
                                        let t = newTaskText.trimmingCharacters(in: .whitespacesAndNewlines)
                                        guard !t.isEmpty else { return }
                                        withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                                            todayTasks.append(t)
                                            newTaskText = ""
                                        }
                                        Haptics.impact(.soft)
                                    } label: {
                                        Image(systemName: "plus.circle.fill")
                                            .font(.title3)
                                    }
                                    .buttonStyle(.plain)
                                }

                                Text("提示：这里的“日程”不是严格排期，而是帮你减少选择、降低启动成本。")
                                    .font(.footnote)
                                    .foregroundStyle(.secondary)
                            }
                        }

                        GlassCard {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("现在开始一小段")
                                    .font(.headline)

                                if !isRunning && session == nil {
                                    Picker("时长", selection: $selectedMinutes) {
                                        ForEach(options, id: \.self) { m in
                                            Text("\(m) 分钟").tag(m)
                                        }
                                    }
                                    .pickerStyle(.segmented)

                                    PrimaryButton(title: "开始", systemImage: "play.fill") {
                                        start()
                                    }

                                    Text("无论是否完成，都会记录为一次“开始”。")
                                        .font(.footnote)
                                        .foregroundStyle(.secondary)
                                } else {
                                    TimerRunningCard(
                                        remainingSec: remainingSec,
                                        totalSec: (session?.durationSec ?? selectedMinutes * 60),
                                        isRunning: isRunning,
                                        onToggle: toggle,
                                        onStop: stopAndAskOutcome
                                    )
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
                    .padding(.bottom, 28)
                }
            }
            .navigationTitle("日程")
            .sheet(isPresented: $showingOutcomeSheet) {
                if let s = session {
                    NavigationStack {
                        TimerOutcomeView(session: s) {
                            // reset
                            session = nil
                            isRunning = false
                            remainingSec = selectedMinutes * 60
                        }
                    }
                    .presentationDetents([.medium, .large])
                }
            }
            .onChange(of: selectedMinutes) { _, newValue in
                if session == nil && !isRunning {
                    remainingSec = newValue * 60
                }
            }
            .onReceive(Timer.publish(every: 1, on: .main, in: .common).autoconnect()) { _ in
                guard isRunning else { return }
                guard remainingSec > 0 else {
                    isRunning = false
                    stopAndAskOutcome()
                    return
                }
                remainingSec -= 1
            }
            .onAppear { show = true }
            .softAppear(show)
        }
    }

    private func start() {
        let s = TimerSession(durationSec: selectedMinutes * 60)
        modelContext.insert(s)
        session = s
        remainingSec = s.durationSec
        isRunning = true
        Haptics.impact(.medium)
    }

    private func toggle() {
        withAnimation(.spring(response: 0.28, dampingFraction: 0.85)) {
            isRunning.toggle()
        }
        Haptics.impact(.soft)
    }

    private func stopAndAskOutcome() {
        guard let s = session else { return }
        isRunning = false
        s.endedAt = Date()
        showingOutcomeSheet = true
        Haptics.impact(.rigid)
    }
}

private struct TimerRunningCard: View {
    let remainingSec: Int
    let totalSec: Int
    let isRunning: Bool
    let onToggle: () -> Void
    let onStop: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            Group {
                if #available(iOS 17.0, *) {
                    Text(format(remainingSec))
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .monospacedDigit()
                        .contentTransition(.numericText())
                } else {
                    Text(format(remainingSec))
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .monospacedDigit()
                }
            }

            ProgressView(value: Double(totalSec - remainingSec), total: Double(max(totalSec, 1)))

            HStack(spacing: 12) {
                SecondaryButton(title: isRunning ? "暂停" : "继续", systemImage: isRunning ? "pause.fill" : "play.fill") {
                    onToggle()
                }

                PrimaryButton(title: "结束", systemImage: "stop.fill") {
                    onStop()
                }
            }
        }
        .padding(.top, 4)
        .animation(.spring(response: 0.35, dampingFraction: 0.88), value: isRunning)
    }

    private func format(_ sec: Int) -> String {
        let m = sec / 60
        let s = sec % 60
        return String(format: "%02d:%02d", m, s)
    }
}
