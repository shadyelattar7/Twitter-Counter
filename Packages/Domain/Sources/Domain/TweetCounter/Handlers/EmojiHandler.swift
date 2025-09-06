//
//  EmojiHandler.swift
//  Domain
//
//  Created by Al-attar on 03/09/2025.
//


import Foundation

public final class EmojiHandler: TweetCountHandler {
    public var next: TweetCountHandler?

    public init(next: TweetCountHandler? = nil) {
        self.next = next
    }

    public func handle(_ text: Substring) -> (remaining: Substring, count: Int) {
        var totalCount = 0
        var remainingText = text

        // This pattern matches standalone emoji or emoji sequences with ZWJ, skin tones, etc.
        let pattern = "(?:\\p{Emoji_Presentation}|\\p{Emoji}\\uFE0F|\\p{Emoji_Modifier_Base}\\p{Emoji_Modifier}|\\p{Emoji}(?:\\u200D\\p{Emoji})+)"

        if let regex = try? NSRegularExpression(pattern: pattern, options: [.useUnicodeWordBoundaries]) {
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
