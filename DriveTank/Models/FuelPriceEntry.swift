//
//  FuelPriceEntry.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import Foundation
import SwiftData

@Model
final class FuelPriceEntry {

    var stationName: String
    var fuelTypeRawValue: String
    var pricePerLiter: Double
    var liters: Double
    var odometerKilometers: Double
    var createdAt: Date
    var notes: String

    init(
        stationName: String,
        fuelType: FuelType,
        pricePerLiter: Double,
        liters: Double,
        odometerKilometers: Double,
        createdAt: Date = .now,
        notes: String = ""
    ) {
        self.stationName = stationName
        self.fuelTypeRawValue = fuelType.rawValue
        self.pricePerLiter = pricePerLiter
        self.liters = liters
        self.odometerKilometers = odometerKilometers
        self.createdAt = createdAt
        self.notes = notes
    }

    var fuelType: FuelType {
        FuelType(rawValue: fuelTypeRawValue) ?? .e10
    }

    var totalPrice: Double {
        pricePerLiter * liters
    }

    var priceText: String {
        pricePerLiter.formatted(
            .currency(code: "EUR").precision(.fractionLength(3))
        ) + "/l"
    }

    var totalPriceText: String {
        totalPrice.formatted(
            .currency(code: "EUR").precision(.fractionLength(2))
        )
    }

    var litersText: String {
        liters.formatted(.number.precision(.fractionLength(2))) + " l"
    }
}
