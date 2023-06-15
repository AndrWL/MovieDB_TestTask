//
//  File.swift
//  MovieDB
//
//  Created by Developer on 09.02.2023.
//


fileprivate protocol Endpoint {
    var endpoint: String { get }
    var value: String { get }
}

enum Endpoints {
    fileprivate static var version: Int = 3
    fileprivate static var baseUrl: String { return "\(Config.baseUrl)/\(Endpoints.version)" }

    enum movie: Endpoint {
        internal var endpoint: String { return "movie"}
        case popular
        case search

        var value: String {
            switch self {
            case .popular: return "\(Endpoints.baseUrl)/\(endpoint)/popular"
            case .search: return "\(Endpoints.baseUrl)/search/\(endpoint)"
            }
        }
    }

    enum genre: Endpoint {
        internal var endpoint: String { return "genre" }

        case all

        var value: String {
            switch self {
            case .all: return "\(Endpoints.baseUrl)/\(endpoint)/movie/list"
            }
        }
    }
}
