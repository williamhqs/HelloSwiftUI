//
//  ArticleStore.swift
//  HelloSwiftUI
//
//  Created by Hu Qiushi on 2026/12/6.
//

import Combine
import Foundation

final class ArticleStore: ObservableObject {
    
    @Published private(set) var state: ArticleState
    
    private let reducer: ArticleReducer
    private let service: ArticleService
    
    
    init(reducer: ArticleReducer, service: ArticleService) {
        self.reducer = reducer
        self.service = service
        self.state = ArticleState()
    }

    func dispatch(_ intent: ArticleIntent) async {
        
        state = reducer.reduce(state, intent)
        
        switch intent {
        case .loadInitial, .refresh, .retry:
            do {
                let articles = try await service.fetch()
                await dispatch(.loadSuccess(articles))
            } catch {
                await dispatch(.loadFailed(error))
            }
        default:
            break
        }
    }
    
}
