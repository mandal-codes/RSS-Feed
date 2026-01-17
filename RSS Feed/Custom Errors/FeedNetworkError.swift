//
//  FeedNetworkError.swift
//  RSS Feed
//
//  Created by Shubham Mandal on 17/01/26.
//

import Foundation

enum FeedNetworkError: Error, CustomStringConvertible {
    case invalidURL
    case requestFailed(error: Error)
    case badStatusCode(Int)
    case noData

    var description: String {
        switch self {
        case .invalidURL:
            return "The URL is malformed"
        case .requestFailed(let error):
            return "Request failed with error: \(error.localizedDescription)"
        case .badStatusCode(let code):
            return "Bad status code: \(code)"
        case .noData:
            return "No data received"
        }
    }
}
