//
//  ArticleService.swift
//  HelloSwiftUI
//
//  Created by Hu Qiushi on 2026/12/6.
//

import Foundation

protocol ArticleService {
    func fetch() async throws -> [String]
}

struct MockArticleService: ArticleService {
    func fetch() async throws -> [String] {
        try await Task.sleep(for: .seconds(1.5))
        if Bool.random() {
            return ["MVI 架构详解", "SwiftUI 实战", "Combine 进阶"]
        } else {
            throw NSError(domain: "mock", code: -1, userInfo: [NSLocalizedDescriptionKey: "网络连接超时"])
        }
    }
}
