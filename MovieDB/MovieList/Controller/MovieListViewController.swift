//Created for MovieDB in 2023
// Using Swift 5.0

import UIKit
import Kingfisher

protocol MovieListDisplayLogic: AnyObject {
    func display(viewModel: MovieListDataFlow.Movies.ViewModel)
}

class MovieListViewController: UIViewController {
    let interactor: MovieListBusinessLogic

    lazy var searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.setupSearchBar(background: Colors.bgPrimary)
        searchBar.setPositionAdjustment(.init(horizontal: 16, vertical: 16), for: UISearchBar.Icon.search)
        searchBar.delegate = self

        return searchBar
    }()

    lazy var tableView: UITableView = {
        let table = UITableView()
        table.register(MovieCell.self, forCellReuseIdentifier: "cell")
        table.dataSource = self
        table.delegate = self
        table.separatorStyle = .none
        table.showsVerticalScrollIndicator = false
        table.backgroundColor = .black

        return table
    }()

    private lazy var spinnerView: UIActivityIndicatorView = {
        let spinner = UIActivityIndicatorView(style: .medium)
        spinner.frame = CGRect(x: 0, y: 0, width: tableView.frame.width, height: CGFloat(44))

        spinner.color = .white
        return spinner
    }()

    public var movies: [Movie] = [] {
        didSet {
            tableView.reloadData()
            hideSpinner()
        }
    }
    
    public var genre: [Genre] = []
    public var currentPage: Int = 1
    public var maxPage: Int = 5
    public var search: Bool = false
    public var searchText = ""

    // MARK: - Internal Properties
    public var state: State {
        didSet {
            updateState()
        }
    }

    // MARK: - Initialization
    init(interactor: MovieListBusinessLogic, state: State) {
        self.interactor = interactor
        self.state = state

        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        return nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        state = { state }()
        configureView()
        configureNavigation()
    }

    func showSpinner() {
        tableView.tableFooterView = spinnerView
        tableView.tableFooterView?.isHidden = false
        spinnerView.startAnimating()
    }

    func hideSpinner() {
        if tableView.subviews.contains(where: { $0 == spinnerView }) {
            tableView.tableFooterView?.isHidden = true
            spinnerView.stopAnimating()
        }
    }

    // MARK: - Private Methods
    private func configureView() {
        [searchBar, tableView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }

        makeConstraints()
    }

    private func makeConstraints() {
        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: view.topAnchor),
            searchBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            searchBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            tableView.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: 8),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: 16),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
    }

    private func configureNavigation() {
        configureNavigationBar(
            largeTitleColor: Colors.textPrimary,
            backgroundColor: Colors.bgPrimary,
            tintColor: Colors.iconSecondary,
            title: "🍿 Movies",
            preferredLargeTitle: false
        )
    }
}
