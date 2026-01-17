//
//  FeedSource.swift
//  RSS Feed
//
//  Created by Shubham Mandal on 17/01/26.
//

import Foundation

struct FeedSource: Identifiable, Hashable {
    let id: UUID = UUID()
    let name: String
    let url: URL
    let type: FeedType

    static var placeholder: Self {
        all[0]
    }

    static var all: [Self] {
        [
            FeedSource(name: "MMA Fighting", url: FeedURL.mmaFighting.url, type: .atom),
            FeedSource(name: "MMA Mania", url: FeedURL.mmaMania.url, type: .atom),
            FeedSource(name: "Sherdog", url: FeedURL.sherdog.url, type: .rss),
            FeedSource(name: "BJ Penn", url: FeedURL.bjPenn.url, type: .rss),
            FeedSource(name: "Boxing News 24", url: FeedURL.boxingNews24.url, type: .rss),

        ]
    }
}


