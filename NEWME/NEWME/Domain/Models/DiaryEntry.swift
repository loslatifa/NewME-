//
//  DiaryEntry.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import Foundation
import SwiftData

@Model
final class DiaryEntry {
    @Attribute(.unique) var id: UUID
    var createdAt: Date

    /// -2..+2
    var mood: Int
    /// 0..2
    var energy: Int
    /// 0..2
    var anxiety: Int

    var text: String
    var tags: [String]

    init(
        id: UUID = UUID(),
        createdAt: Date = Date(),
        mood: Int,
        energy: Int,
        anxiety: Int,
        text: String = "",
        tags: [String] = []
    ) {
        self.id = id
        self.createdAt = createdAt
        self.mood = mood
        self.energy = energy
        self.anxiety = anxiety
        self.text = text
        self.tags = tags
    }
}
