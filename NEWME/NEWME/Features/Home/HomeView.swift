//
//  HomeView.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \DiaryEntry.createdAt, order: .reverse) private var diary: [DiaryEntry]
    @Query(sort: \TimerSession.startedAt, order: .reverse) private var sessions: [TimerSession]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    NavigationLink {
                        TimerStartView()
                    } label: {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("开始")
                                .font(.title2).bold()
                            Text("哪怕只做 2 分钟也算进步。")
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                Section("最近日记") {
                    if diary.isEmpty {
                        Text("还没有日记。先打个心情点也可以。")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(diary.prefix(3)) { entry in
                            DiaryRow(entry: entry)
                        }
                        NavigationLink("查看全部") { DiaryListView() }
                    }
                }

                Section("最近开始记录") {
                    if sessions.isEmpty {
                        Text("还没有开始记录。试试点「开始」计时。")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(sessions.prefix(3)) { s in
                            TimerSessionRow(session: s)
                        }
                    }
                }
            }
            .navigationTitle("NewME 心我")
        }
    }
}

private struct DiaryRow: View {
    let entry: DiaryEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(entry.createdAt.formatted(date: .abbreviated, time: .shortened))
                .font(.caption)
                .foregroundStyle(.secondary)
            Text("心情 \(entry.mood), 能量 \(entry.energy), 焦虑 \(entry.anxiety)")
                .font(.subheadline)
            if !entry.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                Text(entry.text)
                    .lineLimit(2)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

private struct TimerSessionRow: View {
    let session: TimerSession

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(session.startedAt.formatted(date: .abbreviated, time: .shortened))
                .font(.caption)
                .foregroundStyle(.secondary)
            Text("时长 \(session.durationSec / 60) 分钟")
            if let outcome = session.outcome {
                Text(outcome.title)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
