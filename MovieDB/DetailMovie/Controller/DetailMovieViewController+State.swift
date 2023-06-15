//
//  File.swift
//  MovieDB
//
//  Created by Developer on 08.02.2023.
//

import Foundation

extension DetailMovieViewController: DetailMovieDisplayLogic {

    // MARK: - CCSIncomingDisplayLogic
    func display(viewModel: DetailMovieDataFlow.DetailMovie.ViewModel) {
        self.state = viewModel.state
    }
}

extension DetailMovieViewController {
    // MARK: - State
    
    enum State {
        case initial(Movie)
        case error(String)
    }

    // MARK: - Methods
    func updateState() {
        switch state {
        case .initial(let movie):
            self.movie = movie
        case .error(let error):
            showToast(message: error, seconds: 2)
        }
    }
}
