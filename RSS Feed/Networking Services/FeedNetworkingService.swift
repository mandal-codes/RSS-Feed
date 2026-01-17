//
//  FeedNetworkingService.swift
//  RSS Feed
//
//  Created by Shubham Mandal on 17/01/26.
//

import Foundation

class FeedNetworkingService: FeedNetworkingServiceProtocol {
    func fetchData(from url: URL, retryCount: Int) async throws -> (data: Data, response: URLResponse) {
        var currentRetryCount = 1
        var delay: TimeInterval = 0.5
        while currentRetryCount <= retryCount {
            do {
                let (data, response) = try await URLSession.shared.data(from: url)
                guard let httpResponse = response as? HTTPURLResponse else {throw FeedNetworkError.noData}
                guard (200..<300).contains(httpResponse.statusCode) else {throw FeedNetworkError.badStatusCode(httpResponse.statusCode)}

                return (data, response)
            } catch {
                currentRetryCount += 1
                if currentRetryCount > retryCount {
                    throw FeedNetworkError.requestFailed(error: error)
                }
                try await Task.sleep(for: .seconds(delay))
                delay *= 2
            }
        }
        throw FeedNetworkError.noData
    }
    

}
