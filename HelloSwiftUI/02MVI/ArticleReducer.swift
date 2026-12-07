//
//  ArticleReducer.swift
//  HelloSwiftUI
//
//  Created by Hu Qiushi on 2026/12/6.
//

import Foundation

struct ArticleReducer {
    func reduce(_ state: ArticleState, _ intent: ArticleIntent) -> ArticleState {
        var newState = state
        switch intent {
        case .loadInitial:
            newState.status = .loading
        case .retry:
            newState.status = .loading
        case .refresh:
            newState.isRefreshing = true
        case .loadSuccess(let articles):
            newState.articles = articles
            newState.status = .success
            newState.isRefreshing = false
        case .loadFailed(let error):
            newState.status = .error(error.localizedDescription)
            newState.isRefreshing = false
        
        }
        return newState
    }
    
//    private func reduce(_ mutate: (inout ArticleState) -> Void) {
//        var next = state
//        mutate(&next)
//        state = next
//    }
}
