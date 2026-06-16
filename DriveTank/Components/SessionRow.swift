//
//  SessionRow.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftUI

struct SessionRow: View {

    let session: DriveSession

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "flag.fill")
                .foregroundStyle(.blue)
                .frame(width: 32, height: 32)
                .background(Color.blue.opacity(0.12))
                .clipShape(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(
                    session.startedAt.formatted(
                        date: .abbreviated,
                        time: .shortened
                    )
                )
                .font(.subheadline.weight(.semibold))

                Text(session.durationText)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                if !session.vehicleName.isEmpty {
                    Text(session.vehicleName)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(session.distanceText)
                    .font(.subheadline.weight(.bold))
                    .monospacedDigit()

                Text(session.averageSpeedText)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .monospacedDigit()

                if session.estimatedFuelCost > 0 {
                    Text(
                        "\(session.estimatedFuelCostText) - \(session.estimatedFuelText)"
                    )
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
                }
            }
        }
        .padding(10)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}
