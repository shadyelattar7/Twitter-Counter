//
//  TweetRequestBody.swift
//  TweetAPI
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

/// The request body used to post a tweet to the Twitter API.
public struct TweetRequestBody: Codable, Equatable {
    public let text: String

    public init(text: String) {
        self.text = text
    }
}
