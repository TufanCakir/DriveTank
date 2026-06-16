//
//  VehicleRow.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftUI

struct VehicleRow: View {

    @Environment(AppSettingsViewModel.self) private var settings

    let vehicle: VehicleProfile

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "car.fill")
                .foregroundStyle(.blue)
                .frame(width: 36, height: 36)
                .background(Color.blue.opacity(0.12))
                .clipShape(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(vehicle.name)
                    .font(.subheadline.weight(.semibold))

                Text(
                    "\(vehicle.fuelType.title(using: settings)) - \(vehicle.consumptionText)"
                )
                .font(.caption)
                .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(vehicle.fuelPriceText)
                    .font(.subheadline.weight(.bold))
                    .monospacedDigit()

                Text(
                    vehicle.odometerKilometers.formatted(
                        .number.precision(.fractionLength(0))
                    ) + " km"
                )
                .font(.caption)
                .foregroundStyle(.secondary)
                .monospacedDigit()
            }
        }
        .padding(10)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}
