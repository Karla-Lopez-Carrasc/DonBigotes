//
//  Branch.swift
//  DonBigotes
//
//  Created by Karla Lopez on 23/01/26.
//

import Foundation

struct Branch: Codable {
    let id: Int
    let name: String
    let address: String
    let phone: String
    let openingHours: OpeningHours
    let location: Location
    let services: [String]

    private enum CodingKeys: String, CodingKey {
        case id
        case name
        case address
        case phone
        case openingHours = "opening_hours"
        case location
        case services
    }
}
