//
//  TweetCharacterCounter.swift
//  Domain
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation


import Foundation

public final class TweetCharacterCounter: TweetCounterStrategy {
    private let handler: TweetCountHandler

    public init() {
        // Chain: Link → Emoji → CJK → Default
        let defaultHandler = DefaultHandler()
        let cjkHandler = CJKHandler()
        cjkHandler.next = defaultHandler

        let emojiHandler = EmojiHandler()
        emojiHandler.next = cjkHandler

        let linkHandler = LinkHandler()
        linkHandler.next = emojiHandler

        self.handler = linkHandler
    }

    public func countCharacters(in text: String) -> (remainingText: String, count: Int) {
        let result = handler.handle(Substring(text))
        return (String(result.remaining), result.count)
    }
}
