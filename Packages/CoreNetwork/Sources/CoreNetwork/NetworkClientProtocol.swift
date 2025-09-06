//
//  NetworkClientProtocol.swift
//  CoreNetwork
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

/// A protocol that defines a generic network client capable of sending HTTP requests and decoding responses.
///
/// This protocol uses Swift's `async/await` to simplify asynchronous network operations.
/// You can conform to this protocol in any type that uses `URLSession` to fetch and decode data.
///
/// Example usage:
/// ```swift
/// let client: NetworkClientProtocol = NetworkClient()
/// let tweet: TweetResponse = try await client.send(TweetResponse.self, endpoint: PostTweetEndpoint(...))
/// ```
public protocol NetworkClientProtocol {
    
    /// Sends an HTTP request using the given endpoint and returns the decoded response.
    ///
    /// - Parameters:
    ///   - response: The expected response type conforming to `Decodable`.
    ///   - endpoint: The HTTP endpoint describing the request configuration.
    ///
    /// - Returns: A decoded response object of the specified type.
    ///
    /// - Throws: `NetworkError` if the request fails, response is invalid, or decoding fails.
    func send<Response: Decodable>(
        _ response: Response.Type,
        endpoint: HTTPEndpoint
    ) async throws -> Response
}
