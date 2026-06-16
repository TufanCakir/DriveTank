//
//  AppReviewManager.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import Foundation
import Observation

@MainActor
@Observable
final class AppReviewManager {

    @ObservationIgnored private let defaults = UserDefaults.standard
    @ObservationIgnored private let successCountKey = "review.successCount"
    @ObservationIgnored private let lastRequestDateKey =
        "review.lastRequestDate"
    @ObservationIgnored private let minimumSuccessCount = 3
    @ObservationIgnored private let minimumDaysBetweenRequests = 30

    func registerSuccessfulDriveSession() -> Bool {
        registerSuccessfulMoment()
    }

    func registerSuccessfulFuelPriceEntry() -> Bool {
        registerSuccessfulMoment()
    }

    private func registerSuccessfulMoment() -> Bool {
        let successCount = defaults.integer(forKey: successCountKey) + 1
        defaults.set(successCount, forKey: successCountKey)

        guard successCount >= minimumSuccessCount else {
            return false
        }

        if let lastRequestDate = defaults.object(forKey: lastRequestDateKey)
            as? Date,
            let nextRequestDate = Calendar.current.date(
                byAdding: .day,
                value: minimumDaysBetweenRequests,
                to: lastRequestDate
            ),
            Date() < nextRequestDate
        {
            return false
        }

        defaults.set(Date(), forKey: lastRequestDateKey)
        return true
    }
}
