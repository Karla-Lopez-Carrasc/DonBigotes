//
//  Store.swift
//  DonBigotes
//
//  Created by Karla Lopez on 23/01/26.
//

import Foundation

struct Store: Codable {

    let name: String
    let slogan: String
    let description: String
    let logoURL: String
    let branches: [Branch]

    private enum CodingKeys: String, CodingKey {
        case name
        case slogan
        case description
        case logoURL = "logo_url"
        case branches
    }

    // MARK: - JSON Loader

    static func load() -> Store {
        guard
            let url = Bundle.main.url(forResource: "don_bigotes", withExtension: "json"),
            let data = try? Data(contentsOf: url),
            let root = try? JSONDecoder().decode(StoreResponse.self, from: data)
        else {
            fatalError("Could not load don_bigotes.json")
        }

        return root.store
    }
}

// MARK: - Root JSON Wrapper

private struct StoreResponse: Codable {
    let store: Store
}

