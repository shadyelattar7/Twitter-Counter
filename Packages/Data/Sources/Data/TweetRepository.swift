//
//  TweetRepository.swift
//  Data
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation
import CoreNetwork
import Domain
import TweetAPI

/// A repository responsible for sending tweets via Twitter API.
public final class TweetRepository {

    /// Network layer client to handle requests
    private let network: NetworkClientProtocol

    /// Initializes the repository with a network client.
    public init(network: NetworkClientProtocol) {
        self.network = network
    }
}

extension TweetRepository: TweetRepositoryProtocol {

    /// Sends a tweet to the Twitter API.
    ///
    /// - Parameters:
    ///   - token: The bearer token used for authentication.
    ///   - tweetText: The content of the tweet.
    /// - Returns: A decoded `TweetResponse` if the tweet is posted successfully.
    public func postTweet(
        text tweetText: String
    ) async throws -> TweetEntity {
        try await network.send(
            TweetEntity.self,
            endpoint: TweetAPI.TweetEndpoint.postTweet(content: tweetText)
        )
    }
}
