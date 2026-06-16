//
//  DriveMapStyleOption.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import MapKit
import SwiftUI

enum DriveMapStyleOption: String, CaseIterable, Identifiable {

    case standard
    case satellite
    case hybrid

    var id: String { rawValue }

    func title(using settings: AppSettingsViewModel) -> String {
        settings.text("map.style.\(rawValue)")
    }

    func mapStyle(showsTraffic: Bool, realisticElevation: Bool) -> MapStyle {
        let elevation: MapStyle.Elevation =
            realisticElevation ? .realistic : .automatic

        switch self {
        case .standard:
            return .standard(
                elevation: elevation,
                emphasis: .automatic,
                pointsOfInterest: .all,
                showsTraffic: showsTraffic
            )
        case .satellite:
            return .imagery(elevation: elevation)
        case .hybrid:
            return .hybrid(
                elevation: elevation,
                pointsOfInterest: .all,
                showsTraffic: showsTraffic
            )
        }
    }
}
