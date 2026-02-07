//
//  HomeViewModel.swift
//  DonBigotes
//
//  Created by Karla Lopez on 23/01/26.
//

import Foundation

class HomeViewModel {

    private let store: Store

    // MARK: - Exposed properties

    var storeName: String { store.name }
    var slogan: String { store.slogan }
    var description: String { store.description }
    var logoURL: String { store.logoURL }
    var branches: [Branch] { store.branches }

    // MARK: - Init

    init() {
        self.store = HomeViewModel.loadStoreData()
    }

    // MARK: - Data loading

    private static func loadStoreData() -> Store {
        guard
            let url = Bundle.main.url(forResource: "don_bigotes", withExtension: "json"),
            let data = try? Data(contentsOf: url),
            let root = try? JSONDecoder().decode(StoreRoot.self, from: data)
        else {
            fatalError("Failed to load don_bigotes.json")
        }

        return root.store
    }
}

// MARK: - Root JSON

private struct StoreRoot: Codable {
    let store: Store
}

