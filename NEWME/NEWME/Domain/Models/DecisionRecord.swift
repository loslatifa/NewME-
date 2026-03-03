//
//  DecisionRecord.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import Foundation
import SwiftData

enum DecisionMode: String, Codable, CaseIterable, Identifiable {
    case twoChoices
    case threeChoices

    var id: String { rawValue }

    var title: String {
        switch self {
        case .twoChoices: return "二选一"
        case .threeChoices: return "三选一"
        }
    }
}

@Model
final class DecisionRecord {
    @Attribute(.unique) var id: UUID
    var createdAt: Date
    var modeRaw: String
    var options: [String]
    var result: String
    var reason: String

    init(
        id: UUID = UUID(),
        createdAt: Date = Date(),
        mode: DecisionMode,
        options: [String],
        result: String,
        reason: String
    ) {
        self.id = id
        self.createdAt = createdAt
        self.modeRaw = mode.rawValue
        self.options = options
        self.result = result
        self.reason = reason
    }

    var mode: DecisionMode {
        DecisionMode(rawValue: modeRaw) ?? .twoChoices
    }
}

