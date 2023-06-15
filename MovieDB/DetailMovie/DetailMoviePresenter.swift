//
//  File.swift
//  MovieDB
//
//  Created by Developer on 08.02.2023.
//

protocol DetailMoviePresentationLogic: class {
    func presentUpload(response: DetailMovieDataFlow.DetailMovie.Response)
}

final class DetailMoviePresenter: DetailMoviePresentationLogic {

    // MARK: - Properties
    weak var viewController: DetailMovieViewController?

    // MARK: - CCSIncomingPresentationLogic
    func presentUpload(response: DetailMovieDataFlow.DetailMovie.Response) {
        var viewModel: DetailMovieDataFlow.DetailMovie.ViewModel
        defer { viewController?.display(viewModel: viewModel) }

        switch response.result {
        case .successfull(let model):
            viewModel = .init(state: .initial(model))
        case .failed(let error):
            viewModel = .init(state: .error(error.localizedDescription))
        }
    }
}
