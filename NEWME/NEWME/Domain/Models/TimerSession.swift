import Foundation
import SwiftData

enum TimerOutcome: String, Codable, CaseIterable, Identifiable {
    case done
    case partial
    case hard

    var id: String { rawValue }

    var title: String {
        switch self {
        case .done: return "我做到了"
        case .partial: return "我做了一点"
        case .hard: return "我今天真的很难"
        }
    }

    var supportiveMessage: String {
        switch self {
        case .done:
            return "你做到了。不是靠意志力硬扛，而是你真的开始行动了。"
        case .partial:
            return "你已经启动了，这本身就很重要。做一点也算进步。"
        case .hard:
            return "今天很难也没关系。你愿意面对并停下来照顾自己，已经很不容易。"
        }
    }
}

@Model
final class TimerSession {
    @Attribute(.unique) var id: UUID = UUID()
    var startedAt: Date = Date()
    var durationSec: Int
    var endedAt: Date? = nil

    /// 空字符串代表 nil（避免 SwiftData Optional 推断问题）
    var outcomeRaw: String = ""

    var note: String = ""

    init(durationSec: Int) {
        self.durationSec = durationSec
    }

    var outcome: TimerOutcome? {
        get {
            outcomeRaw.isEmpty ? nil : TimerOutcome(rawValue: outcomeRaw)
        }
        set {
            outcomeRaw = newValue?.rawValue ?? ""
        }
    }
}
