//
//  MockTweetRepository.swift
//  Data
//
//  Created by Al-attar on 06/09/2025.
//

import Foundation
import Domain

/// Very simple mock repository for posting tweets.
public final class MockTweetRepository: TweetRepositoryProtocol {
    
    public private(set) var lastPostedText: String?
    
    public init() {}
    
    public func postTweet(text: String) async throws -> TweetEntity {
        lastPostedText = text
        
        try? await Task.sleep(nanoseconds: 500_000_000)
        
        return TweetEntity(id: UUID().uuidString, text: text)
    }
}
