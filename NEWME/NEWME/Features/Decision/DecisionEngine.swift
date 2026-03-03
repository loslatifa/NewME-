//
//  DecisionEngine.swift
//  NEWME
//
//  Created by Kirsch Garrix on 2026/3/3.
//

import Foundation

enum DecisionEngine {
    static func decide(mode: DecisionMode, options: [String]) -> (pick: String, reason: String) {
        // V1: deterministic, lightweight, avoids over-analysis.
        // Rule: if 3 choices -> eliminate the "most reversible" guess by length heuristic, then 2-choice.
        switch mode {
        case .twoChoices:
            return pickBetweenTwo(a: options[0], b: options[1])

        case .threeChoices:
            let trimmed = options
            let eliminatedIndex = indexToEliminate(trimmed)
            let remaining = trimmed.enumerated().filter { $0.offset != eliminatedIndex }.map { $0.element }
            let res = pickBetweenTwo(a: remaining[0], b: remaining[1])
            let reason = "我先帮你淘汰了一个最不占优的选项（用于减少决策负担），然后在剩下两个里做出建议。\n\n最终建议：\(res.pick)\n原因：\(res.reason)"
            return (res.pick, reason)
        }
    }

    private static func pickBetweenTwo(a: String, b: String) -> (pick: String, reason: String) {
        // Simple heuristic: choose the one that looks more "actionable" (shorter often equals clearer).
        if a.count == b.count {
            let pick = Bool.random() ? a : b
            return (pick, "你已经在两个都可行的范围里了。为了避免卡住，我替你做一次裁决；你也可以把另一个放到“以后再说”。")
        }
        let pick = (a.count < b.count) ? a : b
        return (pick, "我优先选择更清晰、更容易立刻开始的那个（通常更短的描述更可执行）。先行动 5 分钟，再看是否需要调整。")
    }

    private static func indexToEliminate(_ options: [String]) -> Int {
        // Eliminate the longest one as a proxy for "more complex / harder to start".
        var idx = 0
        var maxLen = -1
        for (i, s) in options.enumerated() {
            if s.count > maxLen {
                maxLen = s.count
                idx = i
            }
        }
        return idx
    }
}
