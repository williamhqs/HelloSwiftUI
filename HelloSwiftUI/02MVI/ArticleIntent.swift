//
//  ArticleIntent.swift
//  HelloSwiftUI
//
//  Created by Hu Qiushi on 2026/12/6.
//

enum ArticleIntent {
    case loadInitial
    case refresh
    case retry
    case loadSuccess([String])
    case loadFailed(Error)
}

