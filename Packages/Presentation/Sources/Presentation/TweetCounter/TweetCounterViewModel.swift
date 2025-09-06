//
//  TweetCounterViewModel.swift
//  Presentation
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation
import Domain

@MainActor
final class TweetCounterViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var tweetText = ""
    @Published var remainingCount = 280
    @Published var isPosting = false
    @Published var showSuccess = false
    
    // MARK: - Dependencies
    private let tweetUseCase: TweetUseCaseProtocol
    private let mockTweetUseCase: MockTweetUseCaseProtocol
    private let countUseCase: TweetCharacterCountUseCaseProtocol
    
    // MARK: - Init
    init(
        tweetUseCase: TweetUseCaseProtocol,
        mockTweetUseCase: MockTweetUseCaseProtocol,
        countUseCase: TweetCharacterCountUseCaseProtocol
    ) {
        self.tweetUseCase = tweetUseCase
        self.mockTweetUseCase = mockTweetUseCase
        self.countUseCase = countUseCase
    }
    
    // MARK: - Computed Properties
    var isPostButtonDisabled: Bool {
        tweetText.isEmpty || remainingCount < 0 || isPosting
    }
    
    var typedCountText: String {
        let typed = max(0, 280 - remainingCount)
        return "\(typed)/280"
    }
    
    // MARK: - Logic
    func updateTweet(_ text: String) {
        let countUseCase = self.countUseCase
        
        Task {
            let count = await countUseCase.invoke(text: text)
            
            await MainActor.run {
                // If the tweet exceeds the limit, trim it to the last valid state
                if count > 280 {
                    let trimmed = String(text.prefix(tweetText.count - 1))
                    self.tweetText = trimmed
                    return
                }
                self.remainingCount = 280 - count
                print("self.remainingCount: \(self.remainingCount)")
            }
        }
    }
    
    func postTweet() {
        guard !tweetText.isEmpty else { return }
        
        let useCase = self.tweetUseCase
        
        Task { [weak self, useCase] in
            guard let self else { return }
            await MainActor.run { self.isPosting = true }
            defer { Task { @MainActor in self.isPosting = false } }
            
            do {
                _ = try await useCase.invoke(text: self.tweetText)
                await MainActor.run { self.showSuccess = true }
            } catch {
                print("Tweet failed:", error)
            }
        }
    }
    
    func postTweetMock() {
        guard !tweetText.isEmpty else { return }

        let useCase = self.mockTweetUseCase

        Task { [weak self, useCase] in
            guard let self else { return }
            await MainActor.run { self.isPosting = true }

            do {
                _ = try await useCase.invoke(text: self.tweetText)
                await MainActor.run {
                    self.showSuccess = true
                    self.isPosting = false
                }
            } catch {
                print("Mock tweet failed:", error)
                await MainActor.run {
                    self.isPosting = false
                }
            }
        }
    }
}
