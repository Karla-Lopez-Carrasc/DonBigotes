//
//  BranchDetailViewModel.swift
//  DonBigotes
//
//  Created by Karla Lopez on 23/01/26.
//

import Foundation
import CoreLocation

class BranchDetailViewModel {

    private let branch: Branch

    // MARK: - Init

    init(branch: Branch) {
        self.branch = branch
    }

    // MARK: - Basic Info

    var branchName: String {
        branch.name
    }

    var address: String {
        branch.address
    }

    var phone: String {
        branch.phone
    }

    // MARK: - Services

    var servicesText: String {
        branch.services.joined(separator: ", ")
    }

    // MARK: - Opening Hours

    var openingHoursText: String {
        var lines: [String] = []

        lines.append("Opening Hours")

        let weekdays = branch.openingHours.weekdays
        lines.append("Mon–Fri: \(weekdays.open) – \(weekdays.close)")

        let saturday = branch.openingHours.saturday
        lines.append("Saturday: \(saturday.open) – \(saturday.close)")

        if let sunday = branch.openingHours.sunday {
            lines.append("Sunday: \(sunday.open) – \(sunday.close)")
        } else {
            lines.append("Sunday: Closed")
        }

        return lines.joined(separator: "\n")
    }

    // MARK: - Location

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(
            latitude: branch.location.latitude,
            longitude: branch.location.longitude
        )
    }
}
