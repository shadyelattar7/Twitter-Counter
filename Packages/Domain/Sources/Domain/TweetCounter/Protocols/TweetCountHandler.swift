//
//  TweetCountHandler.swift
//  Domain
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

public protocol TweetCountHandler: AnyObject {
    var next: TweetCountHandler? { get set }
    func handle(_ text: Substring) -> (remaining: Substring, count: Int)
}
