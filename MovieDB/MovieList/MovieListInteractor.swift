//
//  MovieListInteractor.swift
//  MovieDB
//
//  Created by Developer on 29.01.2023.
//

import Foundation

protocol MovieListBusinessLogic {
    func getMovies(request: MovieListDataFlow.Movies.Request)
    func getSearch(request: MovieListDataFlow.Movies.Request)
}

final class MovieListInteractor: MovieListBusinessLogic {

    // MARK: - Properties
    private let presenter: MovieListPresentationLogic
    private let provider: MovieApiProtocol

    // MARK: - Initialization
    init(presenter: MovieListPresentationLogic, provider: MovieApiProtocol = MovieService()) {
        self.presenter = presenter
        self.provider = provider
    }

    func getMovies(request: MovieListDataFlow.Movies.Request) {
        let group = DispatchGroup()
        var response: MovieListDataFlow.Movies.Response = .init(result: .failed(error: .network))

        var movies: [Movie] = []
        var genre: [Genre] = []

        group.enter()

        provider.getPopularMovies(page: request.page) { result in
            switch result {
            case .success(let popularMoviesResponse):
                if let moviesList = popularMoviesResponse.results {
                    movies = moviesList
                }
            case .error(let error):
                response = .init(result: .failed(error: .custom(error)))
            }

            group.leave()
        }

        group.enter()

        provider.getGenres { result in
            switch result {
            case .success(let response):
                genre = response
            case .error(let error):
                response = .init(result: .failed(error: .custom(error)))
            }
            group.leave()
        }

        group.notify(queue: .main) {
            if movies.isEmpty {
                self.presenter.presentUpload(response: response)
            } else {
                response = .init(result: .successfull(movies: movies, genre: genre))
                self.presenter.presentUpload(response: response)
            }
        }
    }


    func getSearch(request: MovieListDataFlow.Movies.Request) {
        provider.getSearch(text: request.search ?? "", page: request.page) { result in
            var response: MovieListDataFlow.Movies.Response = .init(result: .failed(error: .network))

            switch result {
            case .success(let movie):
                response = .init(result: .successfull(movies: movie.results ?? [], genre: []))
            case.error(let error):
                response = .init(result: .failed(error: .custom(error)))
            }

            self.presenter.presentSearch(response: response)
        }
    }
}
