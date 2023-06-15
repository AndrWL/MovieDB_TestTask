//Created for MovieDB in 2023
// Using Swift 5.0

import Foundation

extension MovieListViewController: MovieListDisplayLogic {

    // MARK: - CCSIncomingDisplayLogic
    func display(viewModel: MovieListDataFlow.Movies.ViewModel) {
        self.state = viewModel.state
    }
}

extension MovieListViewController {

    // MARK: - State
    enum State {
        case initial
        case displayUpload([Movie], [Genre])
        case displaySearch([Movie])
        case uploadError(String)
    }

    // MARK: - Methods
    func updateState() {
        switch state {
        case .initial:
            interactor.getMovies(request: .init(pulledToRefresh: true, page: currentPage))
        case let .displayUpload(moviesList, genreList):
            movies.append(contentsOf: moviesList)
            if genre.isEmpty {
                genre = genreList
            }

            if currentPage == 1 {
                scrollToTop()
            }
        case .displaySearch(let movieList):
            if currentPage > 1 {
                movies.append(contentsOf: movieList)
            } else {
                movies = movieList
                scrollToTop()
            }
        case let .uploadError(error):
            showToast(message: error, seconds: 2)
        }
    }
}

extension MovieListViewController {
    func scrollToTop() {
        if !movies.isEmpty {
            let indexPath = IndexPath(row: 0, section: 0)
            self.tableView.scrollToRow(at: indexPath, at: .top, animated: true)
        }
    }
}


