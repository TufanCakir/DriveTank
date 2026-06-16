//
//  FuelPriceRow.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftUI

struct FuelPriceRow: View {

    @Environment(AppSettingsViewModel.self) private var settings

    let entry: FuelPriceEntry

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "fuelpump.fill")
                .foregroundStyle(.blue)
                .frame(width: 36, height: 36)
                .background(Color.blue.opacity(0.12))
                .clipShape(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(entry.stationName)
                    .font(.subheadline.weight(.semibold))

                Text(
                    entry.createdAt.formatted(
                        date: .abbreviated,
                        time: .shortened
                    )
                )
                .font(.caption)
                .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(entry.priceText)
                    .font(.headline)
                    .monospacedDigit()

                Text("\(entry.litersText) - \(entry.totalPriceText)")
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
