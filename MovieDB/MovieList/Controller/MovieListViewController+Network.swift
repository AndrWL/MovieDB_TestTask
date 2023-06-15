//
//  MovieListViewController+Network.swift
//  MovieDB
//
//  Created by Developer on 10.02.2023.
//

import Foundation

extension MovieListViewController {
    public func getData(pulledToRefresh: Bool = false) {
//        if pulledToRefresh {
//            filter.offset = 0
//            filter.hasNextPage = true
//        }
//        guard filter.hasNextPage else { return }

        interactor.getMovies(request: .init(pulledToRefresh: true, page: currentPage + 1))
    }
}
