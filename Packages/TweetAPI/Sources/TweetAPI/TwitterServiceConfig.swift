//
//  File 2.swift
//  TweetAPI
//
//  Created by Al-attar on 03/09/2025.
//


import Foundation

/// Configuration constants for Twitter API integration.
public enum TwitterServiceConfig {
    
    // MARK: - Base API
    /// Twitter API base URL.
    public static let baseURL: String = "https://api.twitter.com/2"
    
    /// Default timeout interval for API requests.
    public static var defaultTimeout: TimeInterval {
        return 30
    }
    
    // MARK: - Bearer Token 
    /// Your Bearer token from Twitter Developer Portal.
    public static let bearerToken: String = "AAAAAAAAAAAAAAAAAAAAAEfq3wEAAAAA6AGpkRgZP3mJx28GcLlIp%2FAaG54%3DcGy6EaGBD2GRDtFiT4iXB1Go7XH8MME3RrQd0mDdxabsTGUaby"
    
    /// Default headers for Bearer token requests.
    public static var defaultHeaders: [String: String] {
        [
            "Authorization": "Bearer \(bearerToken)",
            "Content-Type": "application/json"
        ]
    }
    
    // MARK: - for user-authenticated requests like posting a tweet
    public static let apiKey: String = "s1Hq8xht3xjFk6VwzcLNVQQkw"
    public static let apiSecret: String = "QLBfbeBJIBhuKJ4OTQxBWtLB2ewGwFxB0b0lJTW9cTWaD5Fu7q"
    
    public static let accessToken: String = "1426603975952982016-ZnnxNpUtXIK6Lg8IVMKtBrvT6e9qao"
    public static let accessTokenSecret: String = "Qmd0Cw4wsQ0ryc311VdEIso33u24A7BwbovAzr9GpewSe"
}
