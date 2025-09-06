//
//  TweetEndPoint..swift
//  TweetAPI
//
//  Created by Al-attar on 03/09/2025.
//


import Foundation
import CoreNetwork

/// Defines Twitter API endpoints for tweet actions.
public enum TweetEndpoint {
    case postTweet(content: String)
}

extension TweetEndpoint: HTTPEndpoint {
    
    public var baseURL: String {
        TwitterServiceConfig.baseURL
    }
    
    public var path: String {
        switch self {
        case .postTweet:
            return "/tweets"
        }
    }
    
    public var method: HttpMethod {
        .post
    }
    
    public var httpBody: Encodable? {
        switch self {
        case .postTweet(let content):
            return TweetRequestBody(text: content)
        }
    }
    
    public var headers: [String: String]? {
        TwitterServiceConfig.defaultHeaders
    }
    
    public var queryParameters: [URLQueryItem]? {
        nil
    }
    
    public var timeout: TimeInterval? {
        TwitterServiceConfig.defaultTimeout
    }
}
