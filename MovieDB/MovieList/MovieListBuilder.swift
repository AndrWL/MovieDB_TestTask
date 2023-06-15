//Created for MovieDB in 2023
// Using Swift 5.0

import UIKit

final class MovieListBuilder: ModuleBuilder {

    // MARK: - Properties
    private let state: MovieListViewController.State

    // MARK: - Initialization
    init(state: MovieListViewController.State) {
        self.state = state
    }

    // MARK: - ModuleBuilder
    func build() -> UIViewController {
        let presenter = MovieListPresenter()
        let interactor = MovieListInteractor(presenter: presenter)
        let viewController = MovieListViewController(interactor: interactor, state: state)
        presenter.viewController = viewController

        return viewController
    }
}
