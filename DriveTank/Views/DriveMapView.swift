//
//  DriveMapView.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import CoreLocation
import MapKit
import SwiftUI

struct DriveMapView: View {

    @Binding var cameraPosition: MapCameraPosition

    let routeCoordinates: [CLLocationCoordinate2D]
    let mapStyleOption: DriveMapStyleOption
    let showsTraffic: Bool
    let showsRealisticElevation: Bool

    var body: some View {
        Map(position: $cameraPosition) {
            UserAnnotation()

            if routeCoordinates.count > 1 {
                MapPolyline(coordinates: routeCoordinates)
                    .stroke(.blue, lineWidth: 6)
            }

            if let firstCoordinate = routeCoordinates.first {
                Marker(
                    "Start",
                    systemImage: "flag.fill",
                    coordinate: firstCoordinate
                )
                .tint(.green)
            }

            if let lastCoordinate = routeCoordinates.last {
                Marker(
                    "Aktuell",
                    systemImage: "car.fill",
                    coordinate: lastCoordinate
                )
                .tint(.blue)
            }
        }
        .mapControls {
            MapUserLocationButton()
            MapCompass()
            MapPitchToggle()
            MapScaleView()
        }
        .mapStyle(
            mapStyleOption.mapStyle(
                showsTraffic: showsTraffic,
                realisticElevation: showsRealisticElevation
            )
        )
    }
}
