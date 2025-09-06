//
//  TweetCounterStrategy.swift
//  Domain
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

public protocol TweetCounterStrategy {
    /// Calculates the tweet's character count based on Twitter rules.
    func countCharacters(in text: String) -> (remainingText: String, count: Int)
}
