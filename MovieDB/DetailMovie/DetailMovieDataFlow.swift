//
//  File.swift
//  MovieDB
//
//  Created by Developer on 08.02.2023.
//

import Foundation

enum DetailMovieDataFlow {
    enum DetailMovie {
        struct Response {
            let result: GetMovieResult
        }

        struct ViewModel {
            var state: DetailMovieViewController.State
        }
    }
    enum GetMovieResult {
        case successfull(model: Movie)
        case failed(error: DetailMovieDataFlow.Error)
    }
}

extension DetailMovieDataFlow {

    // MARK: - Types
    enum Result<T> {
        case successfull(T)
        case failed(DetailMovieDataFlow.Error)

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
        case custom(String)

        var errorDescription: String? {
            switch self {
            case let .custom(message):
                return message
            }
        }
    }
}
