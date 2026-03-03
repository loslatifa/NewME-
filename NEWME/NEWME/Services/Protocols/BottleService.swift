//
//  BottleService.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import Foundation

struct Bottle: Identifiable, Equatable {
    let id: UUID
    let createdAt: Date
    let moodTag: String?
    let text: String
}

protocol BottleService {
    func throwBottle(text: String, moodTag: String?) async throws
    func pickBottle() async throws -> Bottle?
}

/// Local stub: in-memory demo.
actor LocalBottleService: BottleService {
    private var bottles: [Bottle] = [
        Bottle(id: UUID(), createdAt: Date(), moodTag: "低落", text: "今天有点难，但我还是想试试做一点点。"),
        Bottle(id: UUID(), createdAt: Date(), moodTag: "焦虑", text: "脑子停不下来，想有人告诉我我不是一个人。")
    ]

    func throwBottle(text: String, moodTag: String?) async throws {
        let b = Bottle(id: UUID(), createdAt: Date(), moodTag: moodTag, text: text)
        bottles.insert(b, at: 0)
    }

    func pickBottle() async throws -> Bottle? {
        bottles.randomElement()
    }
}

