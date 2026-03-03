//
//  DiaryListView.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import SwiftUI
import SwiftData

struct DiaryListView: View {
    @Query(sort: \DiaryEntry.createdAt, order: .reverse) private var entries: [DiaryEntry]
    @State private var showingNew = false

    var body: some View {
        NavigationStack {
            List {
                if entries.isEmpty {
                    ContentUnavailableView("还没有日记", systemImage: "book", description: Text("先记录一个心情点，写不写都可以。"))
                } else {
                    ForEach(entries) { entry in
                        NavigationLink {
                            DiaryDetailView(entry: entry)
                        } label: {
                            VStack(alignment: .leading, spacing: 6) {
                                Text(entry.createdAt.formatted(date: .abbreviated, time: .shortened))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                Text("心情 \(entry.mood) · 能量 \(entry.energy) · 焦虑 \(entry.anxiety)")
                                if !entry.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                                    Text(entry.text)
                                        .lineLimit(2)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("日记本")
            .toolbar {
                Button {
                    showingNew = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingNew) {
                NavigationStack { DiaryNewView() }
            }
        }
    }
}

