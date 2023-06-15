//
//  MovieListViewController+Search.swift
//  MovieDB
//
//  Created by Developer on 08.02.2023.
//

import UIKit

extension MovieListViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        self.searchText = searchText

        guard !searchText.isEmpty else {
            currentPage = 1
            search = false
            movies = []
            interactor.getMovies(request: .init(pulledToRefresh: true, page: currentPage))
            return
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.currentPage = 1
            self.search = true
            self.interactor.getSearch(request: .init(pulledToRefresh: true, page: 1, search: searchText))
        }
    }
}
