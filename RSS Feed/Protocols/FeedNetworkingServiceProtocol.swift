//
//  FeedNetworkingServiceProtocol.swift
//  RSS Feed
//
//  Created by Shubham Mandal on 17/01/26.
//

import Foundation

protocol FeedNetworkingServiceProtocol {
    func fetchData(from url: URL, retryCount: Int) async throws -> (data: Data, response: URLResponse)
}
