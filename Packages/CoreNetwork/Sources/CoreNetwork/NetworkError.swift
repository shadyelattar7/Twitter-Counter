//
//  NetworkError.swift
//  CoreNetwork
//
//  Created by Al-attar on 03/09/2025.
//

import Foundation

public enum NetworkError: Error {
    case operationCancelled
    case requestFailed(error: Error)
    case unknownStatusCode
    case unexpectedStatusCode(code: Int)
    case contentEmptyData
    case contentDecoding(error: Error)
}

extension NetworkError: CustomStringConvertible {
    public var description: String {
        switch self {
        case .operationCancelled:
            return "Operation was cancelled"
        case let .requestFailed(error):
            return "Request failed with \(error)"
        case .unknownStatusCode:
            return "The status code is unknown"
        case let .unexpectedStatusCode(code):
            return "The status code is unexpected: \(code)"
        case .contentEmptyData:
            return "The content data is empty"
        case let .contentDecoding(error):
            return "Error while decoding: \(error)"
        }
    }
}
