//
//  MKCoordinateRegion+Demo.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import CoreLocation
import MapKit

extension MKCoordinateRegion {

    static let demoRegion = MKCoordinateRegion(
        center: .demoCenter,
        span: MKCoordinateSpan(latitudeDelta: 0.055, longitudeDelta: 0.055)
    )
}

extension CLLocationCoordinate2D {
    static let demoCenter = CLLocationCoordinate2D(
        latitude: 52.525,
        longitude: 13.397
    )
}
