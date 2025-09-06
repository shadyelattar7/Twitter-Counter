//
//  TweetRepositoryProtocol.swift
//  Domain
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

public protocol TweetRepositoryProtocol {
    /// Sends a tweet with the given content.
    /// - Parameter text: The text of the tweet.
    /// - Returns: A `TweetEntity` with the tweet ID and text.
    func postTweet(text: String) async throws -> TweetEntity
}
