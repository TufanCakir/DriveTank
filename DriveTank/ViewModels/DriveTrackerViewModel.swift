//
//  DriveTrackerViewModel.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import CoreLocation
import Foundation
import Observation

@MainActor
@Observable
final class DriveTrackerViewModel: NSObject, CLLocationManagerDelegate {

    var isTracking = false
    var statusKey = "drive.status.offline"
    var currentLocation: CLLocation?
    var routeCoordinates: [CLLocationCoordinate2D] = []
    var elapsedSeconds = 0
    var distanceMeters = 0.0
    var currentSpeedMetersPerSecond = 0.0

    @ObservationIgnored private let manager = CLLocationManager()
    @ObservationIgnored private var startedAt: Date?
    @ObservationIgnored private var lastLocation: CLLocation?
    @ObservationIgnored private var timerTask: Task<Void, Never>?

    var titleKey: String {
        isTracking ? "drive.title.active" : "drive.title.ready"
    }

    var currentCoordinateKey: String {
        guard let coordinate = currentLocation?.coordinate else {
            return "none"
        }

        return "\(coordinate.latitude),\(coordinate.longitude)"
    }

    var distanceText: String {
        let kilometers = distanceMeters / 1_000
        return kilometers.formatted(.number.precision(.fractionLength(2)))
            + " km"
    }

    var durationText: String {
        let minutes = elapsedSeconds / 60
        let seconds = elapsedSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    var speedText: String {
        let speed = max(currentSpeedMetersPerSecond, 0) * 3.6
        return speed.formatted(.number.precision(.fractionLength(0))) + " km/h"
    }

    var averageSpeedText: String {
        averageSpeedKilometersPerHour.formatted(
            .number.precision(.fractionLength(0))
        ) + " km/h"
    }

    override init() {
        super.init()
        manager.delegate = self
        manager.activityType = .automotiveNavigation
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.distanceFilter = 10
    }

    func prepare() {
        guard
            Bundle.main.object(
                forInfoDictionaryKey: "NSLocationWhenInUseUsageDescription"
            ) != nil
        else {
            statusKey = "drive.status.missing_location_description"
            return
        }

        if manager.authorizationStatus == .notDetermined {
            manager.requestWhenInUseAuthorization()
        } else if manager.authorizationStatus == .authorizedWhenInUse
            || manager.authorizationStatus == .authorizedAlways
        {
            manager.requestLocation()
        }
    }

    func start() {
        startedAt = Date()
        elapsedSeconds = 0
        distanceMeters = 0
        currentSpeedMetersPerSecond = 0
        routeCoordinates = []
        lastLocation = nil
        isTracking = true
        statusKey = "drive.status.gps_active"

        startTimer()
        startLocationUpdatesIfPossible()
    }

    func stop() -> DriveSnapshot {
        isTracking = false
        manager.stopUpdatingLocation()
        stopTimer()
        statusKey = "drive.status.saved"

        let endedAt = Date()
        let startedAt = startedAt ?? endedAt
        let averageSpeed = averageSpeedKilometersPerHour
        self.startedAt = nil

        return DriveSnapshot(
            startedAt: startedAt,
            endedAt: endedAt,
            distanceMeters: distanceMeters,
            averageSpeedKilometersPerHour: averageSpeed
        )
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        if manager.authorizationStatus == .authorizedWhenInUse
            || manager.authorizationStatus == .authorizedAlways
        {
            statusKey =
                isTracking
                ? "drive.status.gps_active"
                : "drive.status.location_ready"

            if isTracking {
                manager.startUpdatingLocation()
            } else {
                manager.requestLocation()
            }
        } else if manager.authorizationStatus == .denied
            || manager.authorizationStatus == .restricted
        {
            statusKey = "drive.status.location_disabled"
        }
    }

    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        guard let location = locations.last else {
            return
        }

        currentLocation = location
        currentSpeedMetersPerSecond = location.speed

        guard isTracking else {
            return
        }

        routeCoordinates.append(location.coordinate)

        if let lastLocation {
            let distance = location.distance(from: lastLocation)

            if distance >= 5 {
                distanceMeters += distance
            }
        }

        lastLocation = location
    }

    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: any Error
    ) {
        statusKey = "drive.status.location_failed"
    }

    private var averageSpeedKilometersPerHour: Double {
        guard elapsedSeconds > 0 else {
            return 0
        }

        let hours = Double(elapsedSeconds) / 3_600
        return (distanceMeters / 1_000) / hours
    }

    private func startTimer() {
        timerTask?.cancel()
        timerTask = Task { @MainActor [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(1))
                self?.elapsedSeconds += 1
            }
        }
    }

    private func stopTimer() {
        timerTask?.cancel()
        timerTask = nil
    }

    private func startLocationUpdatesIfPossible() {
        guard
            Bundle.main.object(
                forInfoDictionaryKey: "NSLocationWhenInUseUsageDescription"
            ) != nil
        else {
            statusKey = "drive.status.missing_location_during_drive"
            return
        }

        if manager.authorizationStatus == .notDetermined {
            manager.requestWhenInUseAuthorization()
        } else if manager.authorizationStatus == .authorizedWhenInUse
            || manager.authorizationStatus == .authorizedAlways
        {
            manager.startUpdatingLocation()
        } else {
            statusKey = "drive.status.location_disabled"
        }
    }
}
