//
//  TimerStartView.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import SwiftUI
import SwiftData
import Combine

struct TimerStartView: View {
    @Environment(\.modelContext) private var modelContext

    @State private var selectedMinutes: Int = 10
    @State private var isRunning = false
    @State private var remainingSec: Int = 10 * 60

    @State private var session: TimerSession?
    @State private var showingOutcomeSheet = false

    private let options = [2, 5, 10, 25]

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("开始计时")
                    .font(.title2).bold()

                if !isRunning && session == nil {
                    Picker("时长", selection: $selectedMinutes) {
                        ForEach(options, id: \.self) { m in
                            Text("\(m) 分钟").tag(m)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)

                    Button {
                        start()
                    } label: {
                        Text("开始")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.horizontal)

                    Text("提示：哪怕最后没完成，也算你已经开始了。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal)
                } else {
                    TimerRunningCard(
                        remainingSec: remainingSec,
                        totalSec: (session?.durationSec ?? selectedMinutes * 60),
                        isRunning: isRunning,
                        onToggle: toggle,
                        onStop: stopAndAskOutcome
                    )
                    .padding(.horizontal)
                }

                Spacer()
            }
            .padding(.top, 20)
            .navigationTitle("开始")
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
        }
    }

    private func start() {
        let s = TimerSession(durationSec: selectedMinutes * 60)
        modelContext.insert(s)
        session = s
        remainingSec = s.durationSec
        isRunning = true
    }

    private func toggle() {
        isRunning.toggle()
    }

    private func stopAndAskOutcome() {
        guard let s = session else { return }
        isRunning = false
        s.endedAt = Date()
        showingOutcomeSheet = true
    }

    private func stop() {
        isRunning = false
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
            Text(format(remainingSec))
                .font(.system(size: 44, weight: .bold, design: .rounded))

            ProgressView(value: Double(totalSec - remainingSec), total: Double(max(totalSec, 1)))

            HStack(spacing: 12) {
                Button {
                    onToggle()
                } label: {
                    Text(isRunning ? "暂停" : "继续")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)

                Button(role: .destructive) {
                    onStop()
                } label: {
                    Text("结束")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding()
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }

    private func format(_ sec: Int) -> String {
        let m = sec / 60
        let s = sec % 60
        return String(format: "%02d:%02d", m, s)
    }
}

