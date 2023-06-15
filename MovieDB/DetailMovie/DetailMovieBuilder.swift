//
//  File.swift
//  MovieDB
//
//  Created by Developer on 08.02.2023.
//

import UIKit

final class DetailMovieBuilder: ModuleBuilder {

    // MARK: - Properties
    private let state: DetailMovieViewController.State

    // MARK: - Initialization
    init(state: DetailMovieViewController.State) {
        self.state = state
    }

    // MARK: - ModuleBuilder
    func build() -> UIViewController {
        let presenter = DetailMoviePresenter()
        let viewController = DetailMovieViewController(state: state)
        presenter.viewController = viewController

        return viewController
    }
}
