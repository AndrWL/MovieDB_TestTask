//Created for MovieDB in 2023
// Using Swift 5.0

protocol MovieListPresentationLogic: class {
    func presentUpload(response: MovieListDataFlow.Movies.Response)
    func presentSearch(response: MovieListDataFlow.Movies.Response)
}

final class MovieListPresenter: MovieListPresentationLogic {

    // MARK: - Properties
    weak var viewController: MovieListViewController?

    // MARK: - CCSIncomingPresentationLogic
    func presentUpload(response: MovieListDataFlow.Movies.Response) {
        var viewModel: MovieListDataFlow.Movies.ViewModel
        defer { viewController?.display(viewModel: viewModel) }

        switch response.result {
        case .successfull(let movies, let genre):
            viewModel = .init(state: .displayUpload(movies, genre))
        case .failed(let error):
            viewModel = .init(state: .uploadError(error.localizedDescription))
        }
    }

    func presentSearch(response: MovieListDataFlow.Movies.Response) {
        var viewModel: MovieListDataFlow.Movies.ViewModel
        defer { viewController?.display(viewModel: viewModel) }

        switch response.result {
        case .successfull(let movies, _):
            viewModel = .init(state: .displaySearch(movies))
        case .failed(let error):
            viewModel = .init(state: .uploadError(error.localizedDescription))
        }
    }
}
