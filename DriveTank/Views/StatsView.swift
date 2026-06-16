//
//  StatsView.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftData
import SwiftUI

struct StatsView: View {

    @Environment(AppSettingsViewModel.self) private var settings
    @Query private var sessions: [DriveSession]

    private var totalDistanceMeters: Double {
        sessions.reduce(0) { $0 + $1.distanceMeters }
    }

    private var totalFuelLiters: Double {
        sessions.reduce(0) { $0 + $1.estimatedFuelLiters }
    }

    private var totalFuelCost: Double {
        sessions.reduce(0) { $0 + $1.estimatedFuelCost }
    }

    var body: some View {
        NavigationStack {
            Grid(horizontalSpacing: 10, verticalSpacing: 10) {
                GridRow {
                    StatTile(
                        title: settings.text("stats.distance"),
                        value: distanceText,
                        systemImage: "road.lanes"
                    )
                    StatTile(
                        title: settings.text("stats.cost"),
                        value: costText,
                        systemImage: "eurosign.circle"
                    )
                }

                GridRow {
                    StatTile(
                        title: settings.text("stats.fuel"),
                        value: fuelText,
                        systemImage: "fuelpump"
                    )
                    StatTile(
                        title: settings.text("stats.cost_per_km"),
                        value: costPerKilometerText,
                        systemImage: "gauge"
                    )
                }
            }
            .padding()
            .navigationTitle(settings.text("stats.title"))
        }
    }

    private var distanceText: String {
        (totalDistanceMeters / 1_000).formatted(
            .number.precision(.fractionLength(2))
        ) + " km"
    }

    private var fuelText: String {
        totalFuelLiters.formatted(.number.precision(.fractionLength(2))) + " l"
    }

    private var costText: String {
        totalFuelCost.formatted(
            .currency(code: "EUR").precision(.fractionLength(2))
        )
    }

    private var costPerKilometerText: String {
        guard totalDistanceMeters > 0 else {
            return "0,00 €/km"
        }

        let costPerKilometer = totalFuelCost / (totalDistanceMeters / 1_000)
        return costPerKilometer.formatted(
            .currency(code: "EUR").precision(.fractionLength(2))
        ) + "/km"
    }
}

#Preview {
    StatsView()
        .environment(AppSettingsViewModel())
        .modelContainer(for: DriveSession.self, inMemory: true)
}
