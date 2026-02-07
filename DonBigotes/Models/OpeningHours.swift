//
//  OpeningHours.swift
//  DonBigotes
//
//  Created by Karla Lopez on 23/01/26.
//

import Foundation

struct OpeningHours: Codable {
    let weekdays: DailySchedule
    let saturday: DailySchedule
    let sunday: DailySchedule?
}
