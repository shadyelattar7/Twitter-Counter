//
//  LinkHandler.swift
//  Domain
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

public final class LinkHandler: TweetCountHandler {
    public var next: TweetCountHandler?

    public init(next: TweetCountHandler? = nil) {
        self.next = next
    }

    public func handle(_ text: Substring) -> (remaining: Substring, count: Int) {
        let pattern = #"https?://[^\s]+"#
        let regex = try? NSRegularExpression(pattern: pattern, options: [])
        let nsrange = NSRange(text.startIndex..<text.endIndex, in: text)
        var count = 0
        var rangesToRemove: [Range<String.Index>] = []

        if let regex = regex {
            let stringText = String(text)
            let matches = regex.matches(in: stringText, options: [], range: nsrange)

            for match in matches {
                if let swiftRange = Range(match.range, in: stringText) {
                    count += 23
                    rangesToRemove.append(swiftRange)
                }
            }

            // Remove the ranges from the text safely in reverse order
            var remainingText = stringText
            for range in rangesToRemove.reversed() {
                remainingText.removeSubrange(range)
            }

            let remaining = Substring(remainingText)

            // Pass to next handler
            if let next = next {
                let (nextRemaining, nextCount) = next.handle(remaining)
                return (nextRemaining, count + nextCount)
            } else {
                return (remaining, count)
            }
        }

        // If regex fails
        if let next = next {
            return next.handle(text)
        } else {
            return (text, 0)
        }
    }
}
