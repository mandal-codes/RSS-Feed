//
//  FeedURL.swift
//  RSS Feed
//
//  Created by Shubham Mandal on 17/01/26.
//

import Foundation

enum FeedURL: String {
    case mmaFighting = "https://www.mmafighting.com/rss/current"
    case mmaMania = "https://www.mmamania.com/rss/current"
    case sherdog = "https://www.sherdog.com/rss/news.xml"
    case bjPenn = "https://www.bjpenn.com/feed/"
    case boxingNews24 = "https://boxingnews24.com/feed"

    var url: URL {
        URL(string: rawValue)!
    }
}
