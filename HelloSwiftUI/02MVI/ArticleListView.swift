//
//  ArticleListView.swift
//  HelloSwiftUI
//
//  Created by Hu Qiushi on 2026/12/6.
//

import SwiftUI

struct ArticleListView: View {
    
    @StateObject private var store = ArticleStore(reducer: ArticleReducer(), service: MockArticleService())
    
    var body: some View {
        NavigationView {
            VStack {
                content
                Spacer()
            }
            .navigationTitle("文章列表")
            .onAppear {
                Task { await store.dispatch(.loadInitial)}
            }
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch store.state.status {
        case .idle:
            Text("准备就绪")
            
        case .loading:
            ProgressView("加载中...")
            
        case .success:
            List(store.state.articles, id: \.self) { article in
                Text(article)
            }.refreshable {
               await store.dispatch(.refresh)
            }
            
        case .error(let message):
            VStack(spacing: 16) {
                Text(message)
                    .foregroundColor(.red)
                Button("重试") {
                    Task { await store.dispatch(.retry) }
                }
                .buttonStyle(.borderedProminent)
            }
        }
    }
}

#Preview {
    ArticleListView()
}
