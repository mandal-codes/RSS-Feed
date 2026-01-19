//
//  ArticleFeedViewModel.swift
//  RSS Feed
//
//  Created by Shubham Mandal on 18/01/26.
//

import Foundation

@Observable
class ArticleFeedViewModel: ArticleFeedViewModelProtocol {
    private let parserService: FeedParserServiceProtocol
    private let networkService: FeedNetworkingServiceProtocol
    var feeds: [FeedSource]
    var selectedFeed: FeedSource?
    var articles: [Article] = []

    func fetchArticlesFromURL(url: URL) async throws -> [Article] {
        let (data, _) = try await networkService.fetchData(from: url, retryCount: 3)
        let articles = try await parserService.parseFeed(data: data)
        return articles
    }

    func selectFeed(_ feed: FeedSource) {
        selectedFeed = feed
    }

    init (feeds: [FeedSource], parserService: FeedParserServiceProtocol, networkService: FeedNetworkingServiceProtocol) {
        self.feeds = feeds
        self.parserService = parserService
        self.networkService = networkService
        self.selectedFeed = feeds.first
    }
}
