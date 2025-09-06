//
//  TweetUseCase.swift
//  Domain
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

// MARK: - TweetUseCaseProtocol

public protocol TweetUseCaseProtocol {
    /// Posts a tweet using the repository layer.
    /// - Parameter text: The tweet content.
    /// - Returns: The created tweet entity.
    /// - Throws: Any network or decoding error.
    func invoke(text: String) async throws -> TweetEntity
}

// MARK: - TweetUseCase

public final class TweetUseCase {
    private let tweetRepository: TweetRepositoryProtocol

    // MARK: - Initialization
    public init(tweetRepository: TweetRepositoryProtocol) {
        self.tweetRepository = tweetRepository
    }
}

// MARK: - Implementation

extension TweetUseCase: TweetUseCaseProtocol {
    public func invoke(text: String) async throws -> TweetEntity {
        try await tweetRepository.postTweet(text: text)
    }
}
