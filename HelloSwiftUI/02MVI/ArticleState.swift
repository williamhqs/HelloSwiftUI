struct ArticleState {
    var articles: [String] = []
    var status: LoadingStatus = .idle
    var isRefreshing: Bool = false
}

enum LoadingStatus: Equatable {
    case idle, loading, success, error(String)
}
