//
//  DefaultHandler.swift
//  Domain
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

public final class DefaultHandler: TweetCountHandler {
    public var next: TweetCountHandler?

    public init() {}

    public func handle(_ text: Substring) -> (remaining: Substring, count: Int) {
        // Count remaining characters as-is
        let count = text.count
        return ("", count)
    }
}
