//
//  Article.swift
//  RSS Feed
//
//  Created by Shubham Mandal on 17/01/26.
//

import Foundation

struct Article: Identifiable, Hashable {
    let id: UUID
    let title: String
    let publishedDate: Date
    let url: URL
}
