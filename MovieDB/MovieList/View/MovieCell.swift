//Created for MovieDB in 2023
// Using Swift 5.0


import UIKit

struct MovieCellViewModel {
    let bannerImage: String?
    let title: String
    let description: String
    let trailingTitle: String
    let progress: Float
}

class MovieCell: UITableViewCell {
    private lazy var bannerImage: UIImageView = {
        let uiImage = UIImageView ()

        return uiImage
    }()
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.textColor = Colors.textPrimary

        return label
    }()
    private lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        label.textColor = Colors.textSecondary

        label.font = label.font.withSize(12)

        return label
    }()
    private lazy var progressView: UIProgressView = {
        let progress = UIProgressView()
        progress.tintColor = Colors.progress
        progress.layer.cornerRadius = 2

        return progress
    }()
    private lazy var trailingLabel: UILabel = {
        let label = UILabel()
        label.textColor = Colors.textSecondary
        label.font = label.font.withSize(12)

        return label
    }()
    private lazy var trailingIcon: UIImageView = {
        let uiImage = UIImageView()
        let image = UIImage(systemName: "chevron.right")?.withRenderingMode(.alwaysTemplate)
        uiImage.tintColor = Colors.iconSecondary
        uiImage.image = image

        return uiImage
    }()
    private lazy var separatorView: UIView = {
        let separator = UIView()
        separator.backgroundColor = Colors.separator

        return separator
    }()

    // MARK: - Init
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        configureViews()
    }

    override func prepareForReuse() {
        super.prepareForReuse()

        roundCorners(corners: [.allCorners], radius: 0)
        separatorView.isHidden = false
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setup(with viewModel: MovieCellViewModel) {
        bannerImage.kf.setImage(with: URL(string: viewModel.bannerImage ?? ""))
        titleLabel.text = viewModel.title
        descriptionLabel.text = viewModel.description
        trailingLabel.text = viewModel.trailingTitle
        progressView.progress = viewModel.progress
    }

    func separatorHide() {
        separatorView.isHidden = true
    }

    private func configureViews() {
        backgroundColor = Colors.bgPrimary
        selectionStyle = .none

        [
            bannerImage,
            titleLabel,
            descriptionLabel,
            progressView,
            separatorView,
            trailingIcon,
            trailingLabel
        ].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            addSubview($0)
        }
        
        makeConstraints()
    }

    private func makeConstraints() {
        NSLayoutConstraint.activate([
            bannerImage.topAnchor.constraint(equalTo: topAnchor),
            bannerImage.leadingAnchor.constraint(equalTo: leadingAnchor),
            bannerImage.widthAnchor.constraint(equalToConstant: 80),
            bannerImage.heightAnchor.constraint(equalTo: heightAnchor),

            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 24),
            titleLabel.leadingAnchor.constraint(equalTo: bannerImage.trailingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -32),
            titleLabel.heightAnchor.constraint(equalToConstant: 20),

            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descriptionLabel.heightAnchor.constraint(equalToConstant: 10),
            descriptionLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),

            trailingIcon.heightAnchor.constraint(equalToConstant: 18),
            trailingIcon.widthAnchor.constraint(equalToConstant: 10),
            trailingIcon.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -24),
            trailingIcon.centerYAnchor.constraint(equalTo: centerYAnchor),

            progressView.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 8),
            progressView.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            progressView.heightAnchor.constraint(equalToConstant: 5),
            progressView.trailingAnchor.constraint(equalTo: trailingIcon.leadingAnchor, constant: -40),

            separatorView.bottomAnchor.constraint(equalTo: bottomAnchor),
            separatorView.heightAnchor.constraint(equalToConstant: 2),
            separatorView.leadingAnchor.constraint(equalTo: bannerImage.trailingAnchor),
            separatorView.trailingAnchor.constraint(equalTo: trailingAnchor),

            trailingLabel.leadingAnchor.constraint(equalTo: progressView.trailingAnchor, constant: 4),
            trailingLabel.centerYAnchor.constraint(equalTo: progressView.centerYAnchor)
        ])
    }
}
