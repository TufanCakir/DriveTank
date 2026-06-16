//
//  FuelPriceSummaryCard.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftUI

struct FuelPriceSummaryCard: View {

    @Environment(AppSettingsViewModel.self) private var settings

    let entry: FuelPriceEntry

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "eurosign.circle.fill")
                .font(.title2)
                .foregroundStyle(.white)
                .frame(width: 44, height: 44)
                .background(Color.green)
                .clipShape(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(settings.text("fuel.best"))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(entry.stationName)
                    .font(.headline)
            }

            Spacer()

            Text(entry.priceText)
                .font(.title3.weight(.bold))
                .monospacedDigit()
        }
        .padding(14)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}
