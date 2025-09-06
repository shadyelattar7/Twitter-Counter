//
//  TweetCounterUseCase.swift
//  Domain
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

public protocol TweetCharacterCountUseCaseProtocol {
    /// Calculates the character count of a tweet text using Twitter rules.
    ///
    /// - Parameter text: Raw tweet content.
    /// - Returns: Total character count according to Twitter strategy.
    func invoke(text: String) async -> Int
}

// MARK: - Implementation

public final class TweetCharacterCountUseCase {
    private let counter: TweetCharacterCounter

    public init(counter: TweetCharacterCounter = TweetCharacterCounter()) {
        self.counter = counter
    }
}

// MARK: - Conformance
extension TweetCharacterCountUseCase: TweetCharacterCountUseCaseProtocol {
    public func invoke(text: String) async -> Int {
        let result = counter.countCharacters(in: text)
        return result.count
    }
}
