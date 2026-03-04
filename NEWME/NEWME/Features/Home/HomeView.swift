import SwiftUI
import SwiftData

struct HomeView: View {
    @Query(sort: \DiaryEntry.createdAt, order: .reverse) private var diary: [DiaryEntry]
    @Query(sort: \TimerSession.startedAt, order: .reverse) private var sessions: [TimerSession]

    @State private var show = false

    var body: some View {
        NavigationStack {
            ZStack {
                AnimatedGradientBackground()

                ScrollView {
                    VStack(spacing: 14) {
                        GlassCard {
                            NavigationLink {
                                ScheduleView()
                            } label: {
                                HStack(spacing: 12) {
                                    Image(systemName: "calendar.badge.clock")
                                        .font(.title2)
                                        .foregroundStyle(.white)
                                        .padding(12)
                                        .background(Color.accentColor.opacity(0.9), in: RoundedRectangle(cornerRadius: 16, style: .continuous))

                                    VStack(alignment: .leading, spacing: 6) {
                                        Text("进入日程")
                                            .font(.title3).bold()
                                        Text("先安排三件事，再开始一小段。")
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .font(.headline)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .buttonStyle(.plain)
                        }

                        GlassCard {
                            VStack(alignment: .leading, spacing: 10) {
                                HStack {
                                    Text("最近日记")
                                        .font(.headline)
                                    Spacer()
                                    NavigationLink("查看全部") { DiaryListView() }
                                        .font(.subheadline.weight(.semibold))
                                }

                                if diary.isEmpty {
                                    Text("还没有日记。先打个心情点也可以。")
                                        .foregroundStyle(.secondary)
                                } else {
                                    ForEach(diary.prefix(3)) { entry in
                                        DiaryRow(entry: entry)
                                            .padding(.vertical, 6)
                                        if entry.id != diary.prefix(3).last?.id {
                                            Divider().opacity(0.4)
                                        }
                                    }
                                }
                            }
                        }

                        GlassCard {
                            VStack(alignment: .leading, spacing: 10) {
                                Text("最近开始记录")
                                    .font(.headline)

                                if sessions.isEmpty {
                                    Text("还没有开始记录。去「日程」里点一次开始吧。")
                                        .foregroundStyle(.secondary)
                                } else {
                                    ForEach(sessions.prefix(3)) { s in
                                        TimerSessionRow(session: s)
                                            .padding(.vertical, 6)
                                        if s.id != sessions.prefix(3).last?.id {
                                            Divider().opacity(0.4)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 14)
                    .padding(.bottom, 28)
                }
            }
            .navigationTitle("NewME 心我")
            .onAppear { show = true }
            .softAppear(show)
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
