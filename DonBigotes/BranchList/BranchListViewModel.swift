//
//  BranchListViewModel.swift
//  DonBigotes
//
//  Created by Karla Lopez on 23/01/26.
//


import Foundation

class BranchListViewModel {

    private let store: Store
    private let allBranches: [Branch]
    private var filteredBranches: [Branch]

    var title: String {
        store.name
    }

    var numberOfBranches: Int {
        filteredBranches.count
    }

    init() {
        self.store = Store.load()
        self.allBranches = store.branches
        self.filteredBranches = store.branches
    }

    func branch(at index: Int) -> Branch {
        filteredBranches[index]
    }

    // MARK: - Search

    func filterBranches(with text: String) {
        guard !text.isEmpty else {
            filteredBranches = allBranches
            return
        }

        let lowercasedText = text.lowercased()

        filteredBranches = allBranches.filter {
            $0.name.lowercased().contains(lowercasedText) ||
            $0.address.lowercased().contains(lowercasedText)
        }
    }

    func resetFilter() {
        filteredBranches = allBranches
    }
}
