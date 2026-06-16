//
//  DriveStatsGrid.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftUI

struct DriveStatsGrid: View {

    @Environment(AppSettingsViewModel.self) private var settings
    let tracker: DriveTrackerViewModel

    var body: some View {
        Grid(horizontalSpacing: 10, verticalSpacing: 10) {
            GridRow {
                StatTile(
                    title: settings.text("stats.distance"),
                    value: tracker.distanceText,
                    systemImage: "road.lanes"
                )
                StatTile(
                    title: settings.text("drive.metric.duration"),
                    value: tracker.durationText,
                    systemImage: "timer"
                )
            }

            GridRow {
                StatTile(
                    title: settings.text("drive.metric.speed"),
                    value: tracker.speedText,
                    systemImage: "speedometer"
                )
                StatTile(
                    title: settings.text("drive.metric.average"),
                    value: tracker.averageSpeedText,
                    systemImage: "gauge.with.dots.needle.bottom.50percent"
                )
            }
        }
    }
}
