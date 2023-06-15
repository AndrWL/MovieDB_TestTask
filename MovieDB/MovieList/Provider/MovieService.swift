//Created for MovieDB in 2023
// Using Swift 5.0

import Foundation

struct Config {
    static let movieApiKey = "815b63b537c380370911f6cb083031b0"
    static let baseUrl = "https://api.themoviedb.org"
}


protocol MovieApiProtocol {
    func getPopularMovies(page: Int, completion: @escaping Response<MoviesResponse>)
    func getGenres(completion: @escaping Response<[Genre]>)
    func getSearch(text: String, page: Int, completion: @escaping Response<MoviesResponse>)
}

class MovieService: NSObject {}

extension MovieService: MovieApiProtocol {
    func getPopularMovies(page: Int, completion: @escaping Response<MoviesResponse>) {
        let request = Request(url: Endpoints.movie.popular.value)
        let params: Params = [
            "api_key": Config.movieApiKey,
            "language": "en-US",
            "page": "\(page)"
        ]

        request.get(params: params) { (result: Result<MoviesResponse>) in
            switch result {
            case .success(let response):
                completion(.success(response))
            case .error(let error):
                completion(.error(error))
            }
        }
    }

    func getGenres(completion: @escaping Response<[Genre]>) {
        let request = Request(url: Endpoints.genre.all.value)
        let params: Params = [
            "api_key": Config.movieApiKey,
            "language": "en-US"
        ]

        request.get(params: params) { (result: Result<GenresResponse>) in
            switch result {
            case .success(let response):
                let genres = response.genres ?? []
                completion(.success(genres))
            case .error(let err):
                completion(.error(err))
            }
        }
    }

    func getSearch(text: String, page: Int, completion: @escaping Response<MoviesResponse>) {
        let request = Request(url: Endpoints.movie.search.value)

        let params: Params = [
            "api_key": Config.movieApiKey,
            "language": "en-US",
            "query": "\(text)",
            "page": "\(page)"
        ]

        request.get(params: params) { (result: Result<MoviesResponse>) in
            switch result {
            case .success(let response):
                completion(.success(response))
            case .error(let error):
                completion(.error(error))
            }
        }
    }
}

extension URL {

    func appending(_ queryItem: String, value: String?) -> URL {

        guard var urlComponents = URLComponents(string: absoluteString) else { return absoluteURL }

        // Create array of existing query items
        var queryItems: [URLQueryItem] = urlComponents.queryItems ??  []

        // Create query item
        let queryItem = URLQueryItem(name: queryItem, value: value)

        // Append the new query item in the existing query items array
        queryItems.append(queryItem)

        // Append updated query items array in the url component object
        urlComponents.queryItems = queryItems

        // Returns the url from new url components
        return urlComponents.url!
    }
}
