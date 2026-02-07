//
//  BranchListViewController.swift
//  DonBigotes
//
//  Created by Karla Lopez on 23/01/26.

import UIKit

class BranchListViewController: UITableViewController {

    private let viewModel = BranchListViewModel()
    private let cellIdentifier = "BranchCell"

    private let searchController = UISearchController(searchResultsController: nil)

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        setupSearchController()
    }

    private func setupView() {
        title = viewModel.title
        navigationItem.largeTitleDisplayMode = .never

        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: cellIdentifier
        )
    }

    private func setupSearchController() {
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Search branches"

        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        definesPresentationContext = true
    }

    // MARK: - TableView DataSource

    override func tableView(_ tableView: UITableView,
                            numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfBranches
    }

    override func tableView(_ tableView: UITableView,
                            cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: cellIdentifier,
            for: indexPath
        )

        let branch = viewModel.branch(at: indexPath.row)

        var configuration = cell.defaultContentConfiguration()
        configuration.text = branch.name
        configuration.secondaryText = branch.address
        configuration.textProperties.font = .preferredFont(forTextStyle: .headline)
        configuration.secondaryTextProperties.font = .preferredFont(forTextStyle: .subheadline)

        cell.contentConfiguration = configuration
        cell.accessoryType = .disclosureIndicator

        return cell
    }

    // MARK: - TableView Delegate

    override func tableView(_ tableView: UITableView,
                            didSelectRowAt indexPath: IndexPath) {

        tableView.deselectRow(at: indexPath, animated: true)

        let branch = viewModel.branch(at: indexPath.row)
        let detailVC = BranchDetailViewController(branch: branch)

        navigationController?.pushViewController(detailVC, animated: true)
    }
}

// MARK: - UISearchResultsUpdating

extension BranchListViewController: UISearchResultsUpdating {

    func updateSearchResults(for searchController: UISearchController) {
        let text = searchController.searchBar.text ?? ""
        viewModel.filterBranches(with: text)
        tableView.reloadData()
    }
}
