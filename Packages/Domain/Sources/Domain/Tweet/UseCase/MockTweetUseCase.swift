//
//  MockTweetUseCase.swift
//  Domain
//
//  Created by Al-attar on 06/09/2025.
//

import Foundation

// MARK: - MockTweetUseCaseProtocol
public protocol MockTweetUseCaseProtocol {
    /// Posts a tweet using the mock repository.
    /// - Parameter text: The tweet content.
    /// - Returns: A mocked tweet entity.
    func invoke(text: String) async throws -> TweetEntity
}

// MARK: - MockTweetUseCase
public final class MockTweetUseCase {
    private let mockRepository: TweetRepositoryProtocol
    
    // MARK: - Initialization
    public init(mockRepository: TweetRepositoryProtocol) {
        self.mockRepository = mockRepository
    }
}

// MARK: - Implementation
extension MockTweetUseCase: MockTweetUseCaseProtocol {
    public func invoke(text: String) async throws -> TweetEntity {
        try await mockRepository.postTweet(text: text)
    }
}
