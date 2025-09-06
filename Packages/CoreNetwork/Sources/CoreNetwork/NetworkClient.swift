//
//  NetworkClient.swift
//  CoreNetwork
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

public final class NetworkClient: NetworkClientProtocol {
    private let session: URLSession

    public init(session: URLSession = .shared) {
        self.session = session
    }

    public func send<Response: Decodable>(
        _ responseType: Response.Type,
        endpoint: HTTPEndpoint
    ) async throws -> Response {
        let (data, _) = try await session.data(for: endpoint.urlRequest)

        guard !data.isEmpty else {
            throw NetworkError.contentEmptyData
        }

        do {
            return try JSONDecoder().decode(responseType, from: data)
        } catch {
            throw NetworkError.contentDecoding(error: error)
        }
    }
}
