//Created for MovieDB in 2023
// Using Swift 5.0

import UIKit
import Kingfisher

extension MovieListViewController: UITableViewDataSource {
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "cell",
            for: indexPath
        ) as! MovieCell

        let movie = movies[indexPath.row]

        showNextPageBy(lastMovie: movie)

        cell.setup(with: MovieCellViewModel(
            bannerImage: movie.posterUrlString,
            title: movie.title ?? "",
            description: makeDescription(with: movie.genreIds),
            trailingTitle: String(movie.voteAverage ?? 0),
            progress: Float(movie.voteAverage ?? 0) / 10
        ))

        return cell
    }

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return movies.count
    }
}

extension MovieListViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        heightForRowAt indexPath: IndexPath
    ) -> CGFloat {
        return 100
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let movie = movies[indexPath.row]

        let viewController = DetailMovieBuilder(state: .initial(movie)).build()
        DispatchQueue.main.async { [weak self] in
            self?.navigationController?.pushViewController(viewController, animated: true)
        }
    }

    func tableView(
        _ tableView: UITableView,
        willDisplay cell: UITableViewCell,
        forRowAt indexPath: IndexPath
    ) {
        guard let cell = cell as? MovieCell else { return }

        configureCell(cell: cell, index: indexPath.row)
    }
}

extension MovieListViewController {
    private func makeDescription(with idList: [Int]?) -> String {
        guard let idList = idList else { return "" }

        return idList.map { id in
            genre.first(where:  { $0.id == id })?.name ?? ""
        }.joined(separator: ", ")
    }

    private func configureCell(cell: MovieCell, index: Int) {
        if movies.first == movies[index] {
            cell.roundCorners(corners: [.topLeft, .topRight], radius: 16)
        } else if movies.last == movies[index] {
            cell.roundCorners(corners: [.bottomLeft, .bottomRight], radius: 16)
            cell.separatorHide()
        }
    }

    private func showNextPageBy(lastMovie: Movie) {
        if lastMovie == movies.last,
           currentPage < maxPage {
            currentPage += 1
            showSpinner()

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                if !self.search {
                    self.interactor.getMovies(request: .init(
                        pulledToRefresh: true,
                        page: self.currentPage
                    ))
                } else {
                    self.interactor.getSearch(request: .init(
                        pulledToRefresh: true,
                        page: self.currentPage,
                        search: self.searchText
                    ))
                }
            }
        }
    }
}
