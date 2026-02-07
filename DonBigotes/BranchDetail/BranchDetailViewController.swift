//
//  BranchDetailViewController.swift
//  DonBigotes
//
//  Created by Karla Lopez on 23/01/26.
//
import UIKit
import MapKit

class BranchDetailViewController: UIViewController {

    private let viewModel: BranchDetailViewModel

    // MARK: - UI

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    private let nameLabel = UILabel()
    private let addressLabel = UILabel()
    private let phoneLabel = UILabel()
    private let hoursLabel = UILabel()
    private let servicesLabel = UILabel()

    private let mapView = MKMapView()

    // MARK: - Init

    init(branch: Branch) {
        self.viewModel = BranchDetailViewModel(branch: branch)
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("Programmatic init only")
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        configureContent()
        configureMap()
    }

    // MARK: - Setup

    private func setupView() {
        view.backgroundColor = .systemBackground
        title = viewModel.branchName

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
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])

        // Labels setup
        nameLabel.font = .preferredFont(forTextStyle: .largeTitle)
        nameLabel.numberOfLines = 0

        addressLabel.font = .preferredFont(forTextStyle: .body)
        addressLabel.numberOfLines = 0

        phoneLabel.font = .preferredFont(forTextStyle: .body)

        hoursLabel.font = .preferredFont(forTextStyle: .body)
        hoursLabel.numberOfLines = 0

        servicesLabel.font = .preferredFont(forTextStyle: .body)
        servicesLabel.numberOfLines = 0

        // Map
        mapView.heightAnchor.constraint(equalToConstant: 300).isActive = true
        mapView.isScrollEnabled = false
        mapView.isZoomEnabled = false

        // Add arranged subviews
        stack.addArrangedSubview(nameLabel)
        stack.addArrangedSubview(addressLabel)
        stack.addArrangedSubview(phoneLabel)
        stack.addArrangedSubview(hoursLabel)
        stack.addArrangedSubview(servicesLabel)
        stack.addArrangedSubview(mapView)
    }

    // MARK: - Content

    private func configureContent() {
        nameLabel.text = viewModel.branchName
        addressLabel.text = "\(viewModel.address)"
        phoneLabel.text = "\(viewModel.phone)"
        hoursLabel.text = viewModel.openingHoursText
        servicesLabel.text = "Services:\n\(viewModel.servicesText)"
    }

    // MARK: - Map

    private func configureMap() {
        let coordinate = viewModel.coordinate

        let annotation = MKPointAnnotation()
        annotation.title = viewModel.branchName
        annotation.coordinate = coordinate

        mapView.addAnnotation(annotation)

        let region = MKCoordinateRegion(
            center: coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        )

        mapView.setRegion(region, animated: false)
    }
}
