//
//  ArticleFeedViewModelProtocol.swift
//  RSS Feed
//
//  Created by Shubham Mandal on 18/01/26.
//

import Foundation

protocol ArticleFeedViewModelProtocol {
    var selectedFeed: FeedSource? {get set}
    var feeds: [FeedSource] {get}
    func selectFeed(_ feed: FeedSource)
    func fetchArticlesFromURL(url: URL) async throws -> [Article]
}
