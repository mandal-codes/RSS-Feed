//
//  FeedParserServiceProtocol.swift
//  RSS Feed
//
//  Created by Shubham Mandal on 18/01/26.
//

import Foundation

protocol FeedParserServiceProtocol {
    func parseFeed(data: Data) async throws -> [Article]
}
