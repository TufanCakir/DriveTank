//
//  DriveStatusHeader.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftUI

struct DriveStatusHeader: View {

    @Environment(AppSettingsViewModel.self) private var settings
    let tracker: DriveTrackerViewModel

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "car.fill")
                .font(.title2)
                .foregroundStyle(.white)
                .frame(width: 44, height: 44)
                .background(tracker.isTracking ? Color.orange : Color.blue)
                .clipShape(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                )

            VStack(alignment: .leading, spacing: 3) {
                Text(settings.text(tracker.titleKey))
                    .font(.headline)
                Text(settings.text(tracker.statusKey))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }

            Spacer()
        }
    }
}
