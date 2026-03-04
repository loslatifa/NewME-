import SwiftUI
import SwiftData

struct DiaryListView: View {
    @Query(sort: \DiaryEntry.createdAt, order: .reverse) private var entries: [DiaryEntry]
    @State private var showingNew = false
    @State private var show = false

    var body: some View {
        NavigationStack {
            ZStack {
                AnimatedGradientBackground()

                ScrollView {
                    VStack(spacing: 12) {
                        if entries.isEmpty {
                            GlassCard {
                                ContentUnavailableView("还没有日记", systemImage: "book", description: Text("先记录一个心情点，写不写都可以。"))
                            }
                        } else {
                            ForEach(entries) { entry in
                                GlassCard {
                                    NavigationLink {
                                        DiaryDetailView(entry: entry)
                                    } label: {
                                        VStack(alignment: .leading, spacing: 8) {
                                            Text(entry.createdAt.formatted(date: .abbreviated, time: .shortened))
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                            Text("心情 \(entry.mood) · 能量 \(entry.energy) · 焦虑 \(entry.anxiety)")
                                                .font(.subheadline)
                                            if !entry.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                                                Text(entry.text)
                                                    .lineLimit(2)
                                                    .foregroundStyle(.secondary)
                                            }
                                        }
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
                    .padding(.bottom, 90)
                }

                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button {
                            Haptics.impact(.light)
                            showingNew = true
                        } label: {
                            Image(systemName: "plus")
                                .font(.title3.weight(.semibold))
                                .foregroundStyle(.white)
                                .padding(16)
                                .background(Color.accentColor, in: Circle())
                                .shadow(color: .black.opacity(0.20), radius: 14, x: 0, y: 10)
                        }
                        .padding(.trailing, 18)
                        .padding(.bottom, 18)
                    }
                }
            }
            .navigationTitle("日记本")
            .onAppear { show = true }
            .softAppear(show)
            .sheet(isPresented: $showingNew) {
                NavigationStack { DiaryNewView() }
            }
        }
    }
}
