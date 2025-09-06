//
//  LocalMockTweetRepository.swift
//  Domain
//
//  Created by Al-attar on 06/09/2025.
//

import XCTest
@testable import Domain

// Simple in-test mock
final class LocalMockTweetRepository: TweetRepositoryProtocol {
    private(set) var lastText: String?
    var shouldThrow = false

    func postTweet(text: String) async throws -> TweetEntity {
        if shouldThrow {
            struct MockErr: Error {}
            throw MockErr()
        }
        lastText = text
        return TweetEntity(id: "mock-id", text: text)
    }
}

final class TweetUseCaseTests: XCTestCase {

    func test_invokeCallsRepositoryAndReturnsEntity() async throws {
        let repo = LocalMockTweetRepository()
        let useCase = TweetUseCase(tweetRepository: repo)

        let entity = try await useCase.invoke(text: "Hi!")
        XCTAssertEqual(entity.text, "Hi!")
        XCTAssertEqual(repo.lastText, "Hi!")
    }

    func test_invokePropagatesError() async {
        let repo = LocalMockTweetRepository()
        repo.shouldThrow = true
        let useCase = TweetUseCase(tweetRepository: repo)

        do {
            _ = try await useCase.invoke(text: "Boom")
            XCTFail("Expected error to be thrown")
        } catch {
            // ok
        }
    }
}
