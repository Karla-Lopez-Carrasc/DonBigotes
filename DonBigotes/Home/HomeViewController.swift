//
//  HomeViewController.swift
//  DonBigotes
//
//  Created by Karla Lopez on 23/01/26.
//


import UIKit

class HomeViewController: UIViewController {

    private let viewModel = HomeViewModel()

    // MARK: - UI

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    private let logoImageView = UIImageView()
    private let nameLabel = UILabel()
    private let sloganLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let viewBranchesButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        configureContent()
    }

    private func setupView() {
        title = viewModel.storeName
        view.backgroundColor = .systemBackground

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])

        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])

        // Logo
        logoImageView.contentMode = .scaleAspectFit
        logoImageView.heightAnchor.constraint(equalToConstant: 150).isActive = true
        stack.addArrangedSubview(logoImageView)

        // Name
        nameLabel.font = .preferredFont(forTextStyle: .largeTitle)
        nameLabel.textAlignment = .center
        nameLabel.numberOfLines = 0
        stack.addArrangedSubview(nameLabel)

        // Slogan
        sloganLabel.font = .preferredFont(forTextStyle: .headline)
        sloganLabel.textAlignment = .center
        sloganLabel.numberOfLines = 0
        sloganLabel.textColor = .secondaryLabel
        stack.addArrangedSubview(sloganLabel)

        // Description
        descriptionLabel.font = .preferredFont(forTextStyle: .body)
        descriptionLabel.numberOfLines = 0
        stack.addArrangedSubview(descriptionLabel)

        // Button
        viewBranchesButton.setTitle("View Branches", for: .normal)
        viewBranchesButton.titleLabel?.font = .preferredFont(forTextStyle: .headline)
        viewBranchesButton.addTarget(self,
                                     action: #selector(viewBranchesTapped),
                                     for: .touchUpInside)
        stack.addArrangedSubview(viewBranchesButton)
    }

    private func configureContent() {
        nameLabel.text = viewModel.storeName
        sloganLabel.text = viewModel.slogan
        descriptionLabel.text = viewModel.description

        if let url = URL(string: viewModel.logoURL) {
            loadImage(from: url)
        } else {
            logoImageView.image = UIImage(systemName: "pawprint.fill")
        }
    }

    private func loadImage(from url: URL) {
        let task = URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data = data,
                  let image = UIImage(data: data) else { return }

            DispatchQueue.main.async {
                self?.logoImageView.image = image
            }
        }
        task.resume()
    }

    // MARK: - Navigation (MODAL)

    @objc
    private func viewBranchesTapped() {
        let branchListVC = BranchListViewController()
        let navigationController = UINavigationController(rootViewController: branchListVC)

        navigationController.modalPresentationStyle = .pageSheet
        navigationController.isModalInPresentation = false // permite deslizar para cerrar

        present(navigationController, animated: true)
    }
}
