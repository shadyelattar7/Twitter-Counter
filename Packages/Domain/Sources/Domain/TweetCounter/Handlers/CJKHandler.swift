//
//  CJKHandler.swift
//  Domain
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

public final class CJKHandler: TweetCountHandler {
    public var next: TweetCountHandler?

    public init(next: TweetCountHandler? = nil) {
        self.next = next
    }

    public func handle(_ text: Substring) -> (remaining: Substring, count: Int) {
        var totalCount = 0
        var remainingText = text

        // Unicode range for most common CJK characters
        let pattern = "[\\u2E80-\\u2EFF\\u2F00-\\u2FDF\\u3040-\\u309F\\u30A0-\\u30FF\\u4E00-\\u9FFF\\uF900-\\uFAFF]"

        if let regex = try? NSRegularExpression(pattern: pattern, options: []) {
            let matches = regex.matches(in: String(remainingText), range: NSRange(remainingText.startIndex..., in: String(remainingText)))

            for match in matches.reversed() {
                if let range = Range(match.range, in: remainingText) {
                    remainingText.removeSubrange(range)
                    totalCount += 2
                }
            }
        }

        if let next = next {
            let (nextRemaining, nextCount) = next.handle(remainingText)
            return (remaining: nextRemaining, count: totalCount + nextCount)
        } else {
            return (remaining: remainingText, count: totalCount)
        }
    }
}
