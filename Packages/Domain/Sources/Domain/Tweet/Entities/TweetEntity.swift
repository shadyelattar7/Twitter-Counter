//
//  TweetEntity.swift
//  Domain
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

/// Represents the structure of a Tweet sent or received from the Twitter API.
public struct TweetEntity: Codable, Equatable, Sendable {
    public let id: String
    public let text: String
    
    public init(id: String, text: String) {
        self.id = id
        self.text = text
    }
}
