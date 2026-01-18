//
//  FeedParserService.swift
//  RSS Feed
//
//  Created by Shubham Mandal on 18/01/26.
//

import Foundation
import FeedKit
import XMLKit

final class FeedParserService: FeedParserServiceProtocol {
    func parseFeed(data: Data) async throws -> [Article] {
        let feed = try Feed(data: data)
        switch feed {
        case .atom(let atomFeed):
            let items = atomFeed.entries ?? []
            let articles: [Article] = items.compactMap { entry -> Article? in
                guard let title = entry.title, let linkStr = entry.links?.first?.attributes?.href, let link = URL(string: linkStr), let pubDate = entry.published else { return nil}
                return Article(id: UUID(), title: title, publishedDate: pubDate, url: link)
            }
            return articles
        case .rss(let rssFeed):
            let items = rssFeed.channel?.items ?? []
            let articles: [Article] = items.compactMap { entry -> Article? in
                guard let title = entry.title, let linkStr = entry.link, let link = URL(string: linkStr), let pubDate = entry.pubDate else { return nil}
                return Article(id: UUID(), title: title, publishedDate: pubDate, url: link)
            }
            return articles
        case .json(_):
            return []
        }
    }


}
