//
//  DriveSession.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import Foundation
import SwiftData

@Model
final class DriveSession {

    var startedAt: Date
    var endedAt: Date
    var distanceMeters: Double
    var averageSpeedKilometersPerHour: Double
    var vehicleName: String
    var fuelTypeRawValue: String
    var fuelPricePerLiter: Double
    var consumptionLitersPer100Kilometers: Double
    var estimatedFuelLiters: Double
    var estimatedFuelCost: Double

    init(
        startedAt: Date,
        endedAt: Date,
        distanceMeters: Double,
        averageSpeedKilometersPerHour: Double,
        vehicleName: String = "",
        fuelType: FuelType = .e10,
        fuelPricePerLiter: Double = 0,
        consumptionLitersPer100Kilometers: Double = 0
    ) {
        self.startedAt = startedAt
        self.endedAt = endedAt
        self.distanceMeters = distanceMeters
        self.averageSpeedKilometersPerHour = averageSpeedKilometersPerHour
        self.vehicleName = vehicleName
        self.fuelTypeRawValue = fuelType.rawValue
        self.fuelPricePerLiter = fuelPricePerLiter
        self.consumptionLitersPer100Kilometers =
            consumptionLitersPer100Kilometers

        let kilometers = distanceMeters / 1_000
        let fuelLiters = kilometers * consumptionLitersPer100Kilometers / 100
        estimatedFuelLiters = fuelLiters
        estimatedFuelCost = fuelLiters * fuelPricePerLiter
    }

    var distanceText: String {
        let kilometers = distanceMeters / 1_000
        return kilometers.formatted(.number.precision(.fractionLength(2)))
            + " km"
    }

    var durationText: String {
        let duration = Int(endedAt.timeIntervalSince(startedAt))
        let minutes = duration / 60
        let seconds = duration % 60
        return "\(minutes) min \(seconds) s"
    }

    var averageSpeedText: String {
        averageSpeedKilometersPerHour.formatted(
            .number.precision(.fractionLength(0))
        ) + " km/h"
    }

    var estimatedFuelText: String {
        estimatedFuelLiters.formatted(.number.precision(.fractionLength(2)))
            + " l"
    }

    var estimatedFuelCostText: String {
        estimatedFuelCost.formatted(
            .currency(code: "EUR").precision(.fractionLength(2))
        )
    }

    var costPerKilometerText: String {
        guard distanceMeters > 0 else {
            return "0,00 €/km"
        }

        let costPerKilometer = estimatedFuelCost / (distanceMeters / 1_000)
        return costPerKilometer.formatted(
            .currency(code: "EUR").precision(.fractionLength(2))
        ) + "/km"
    }
}
