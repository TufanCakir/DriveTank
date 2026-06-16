//
//  VehicleDriveCard.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftUI

struct VehicleDriveCard: View {

    @Environment(AppSettingsViewModel.self) private var settings

    let vehicle: VehicleProfile?

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "fuelpump.fill")
                .foregroundStyle(.white)
                .frame(width: 36, height: 36)
                .background(Color.green)
                .clipShape(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(vehicle?.name ?? settings.text("vehicles.no_selection"))
                    .font(.subheadline.weight(.semibold))

                if let vehicle {
                    Text(
                        "\(vehicle.consumptionText) - \(vehicle.fuelPriceText)"
                    )
                    .font(.caption)
                    .foregroundStyle(.secondary)
                } else {
                    Text(settings.text("vehicles.no_selection_hint"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()
        }
        .padding(10)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}
