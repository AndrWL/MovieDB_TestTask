//Created for MovieDB in 2023
// Using Swift 5.0

import Foundation

enum MovieListDataFlow {
    enum Movies {
        struct Request {
            let pulledToRefresh: Bool
            let page: Int
            var search: String? = nil
        }
        struct Response {
            let result: GetMoviesListResult
        }
        struct ViewModel {
            var state: MovieListViewController.State
        }
    }
    enum GetMoviesListResult {
        case successfull(movies: [Movie], genre: [Genre])
        case failed(error: MovieListDataFlow.Error)
    }
}

extension MovieListDataFlow {

    // MARK: - Types
    enum Result<T> {
        case successfull(T)
        case failed(MovieListDataFlow.Error)

        var hasError: Bool {
            switch self {
            case .successfull:
                return false
            case .failed:
                return true
            }
        }

    }
    enum Error: Swift.Error, LocalizedError {
        case network
        case custom(String)

        var errorDescription: String? {
            switch self {
            case .network: return nil
            case let .custom(message):
                return message
            }
        }
    }
}
