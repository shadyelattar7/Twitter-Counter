//
//  TweetCounterBuilder.swift
//  Presentation
//
//  Created by Al-attar on 03/09/2025.
//

import SwiftUI
import Domain
import Data
import CoreNetwork

public struct TweetCounterBuilder {

    public init() { }

    @MainActor
    public static func build() -> some View {
        // Pick repository based on build configuration
        #if DEBUG
        let tweetRepository: TweetRepositoryProtocol = MockTweetRepository()
        #else
        let network = NetworkClient()
        let tweetRepository: TweetRepositoryProtocol = TweetRepository(network: network)
        #endif

        let tweetUseCase  = TweetUseCase(tweetRepository: tweetRepository)
        let mockTweetUseCase = MockTweetUseCase(mockRepository: tweetRepository)
        let countUseCase  = TweetCharacterCountUseCase()
        let viewModel     = TweetCounterViewModel(
            tweetUseCase: tweetUseCase,
            mockTweetUseCase: mockTweetUseCase,
            countUseCase: countUseCase
        )

        return TweetCounterView(viewModel: viewModel)
    }
}
