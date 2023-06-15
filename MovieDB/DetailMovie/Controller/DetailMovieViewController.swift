//
//  DetailMovieViewController.swift
//  MovieDB
//
//  Created by Developer on 08.02.2023.
//

import UIKit
import Kingfisher

protocol DetailMovieDisplayLogic: AnyObject {
    func display(viewModel: DetailMovieDataFlow.DetailMovie.ViewModel)
}

class DetailMovieViewController: UIViewController {

    // MARK: - Views
    lazy var scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.alwaysBounceHorizontal = false
        scrollView.alwaysBounceVertical = true
        scrollView.showsVerticalScrollIndicator = false

        return scrollView
    }()

    lazy var mainImage: UIImageView = {
        let imageView = UIImageView()
        imageView.kf.setImage(with: URL(string: movie?.posterUrlString ?? ""))

        return imageView
    }()

    lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.textColor = Colors.textPrimary
        label.text = "Overview"
        label.font = label.font.withSize(25)

        return label
    }()

    lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        label.textColor = Colors.textSecondary
        label.text = movie?.overview
        label.numberOfLines = 0

        return label
    }()

    lazy var emptyButton: UIBarButtonItem = {
        return UIBarButtonItem(
            image: UIImage(systemName: "chevron.left"),
            style: .plain, target: self,
            action: #selector(back)
        )
    }()

    lazy var rightButton: UIBarButtonItem = {
        return UIBarButtonItem()
    }()

    // MARK: - Internal Properties
    public var state: State {
        didSet {
            updateState()
        }
    }

    var movie: Movie?

    override func loadView() {
        super.loadView()

        view.backgroundColor = Colors.bgSecondary
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        state = { state }()
        setupView()
        configureNavigation()
    }

    @objc
    private func back() {
        navigationController?.popViewController(animated: true)
    }

    private func configureNavigation() {
        configureNavigationBar(
            largeTitleColor: Colors.textSecondary,
            backgroundColor: Colors.bgPrimary,
            tintColor: Colors.textSecondary,
            title: movie?.title ?? "",
            preferredLargeTitle: false
        )

        navigationItem.backBarButtonItem = nil
        navigationItem.leftBarButtonItem = emptyButton
        navigationItem.rightBarButtonItem = rightButton
        navigationItem.rightBarButtonItem?.isEnabled = false
        navigationItem.rightBarButtonItem?.title = "\(movie?.voteAverage ?? 0) 🏆"
    }

    private func setupView() {
        view.addSubview(scrollView)
        [mainImage, titleLabel, descriptionLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            scrollView.addSubview($0)
        }

        makeConstraints()
    }

    private func makeConstraints() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            mainImage.topAnchor.constraint(equalTo: scrollView.topAnchor),
            mainImage.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            mainImage.heightAnchor.constraint(equalToConstant: 500),
            mainImage.centerXAnchor.constraint(equalTo: scrollView.centerXAnchor),

            titleLabel.topAnchor.constraint(equalTo: mainImage.bottomAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 16),

            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            descriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            descriptionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
    }

    // MARK: - Initialization
    init(state: State) {
        self.state = state
        
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        return nil
    }
}
