//
//  VehicleProfile.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import Foundation
import SwiftData

@Model
final class VehicleProfile {

    var name: String
    var fuelTypeRawValue: String
    var consumptionLitersPer100Kilometers: Double
    var tankCapacityLiters: Double
    var odometerKilometers: Double
    var defaultFuelPricePerLiter: Double
    var createdAt: Date

    init(
        name: String,
        fuelType: FuelType,
        consumptionLitersPer100Kilometers: Double,
        tankCapacityLiters: Double,
        odometerKilometers: Double,
        defaultFuelPricePerLiter: Double,
        createdAt: Date = .now
    ) {
        self.name = name
        self.fuelTypeRawValue = fuelType.rawValue
        self.consumptionLitersPer100Kilometers =
            consumptionLitersPer100Kilometers
        self.tankCapacityLiters = tankCapacityLiters
        self.odometerKilometers = odometerKilometers
        self.defaultFuelPricePerLiter = defaultFuelPricePerLiter
        self.createdAt = createdAt
    }

    var fuelType: FuelType {
        FuelType(rawValue: fuelTypeRawValue) ?? .e10
    }

    var consumptionText: String {
        consumptionLitersPer100Kilometers.formatted(
            .number.precision(.fractionLength(1))
        ) + " l/100 km"
    }

    var fuelPriceText: String {
        defaultFuelPricePerLiter.formatted(
            .currency(code: "EUR").precision(.fractionLength(3))
        ) + "/l"
    }
}
