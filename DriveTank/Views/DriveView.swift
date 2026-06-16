//
//  DriveView.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import MapKit
import StoreKit
import SwiftData
import SwiftUI

struct DriveView: View {

    @Environment(\.modelContext) private var modelContext
    @Environment(\.requestReview) private var requestReview
    @Environment(AppSettingsViewModel.self) private var settings
    @Environment(AppReviewManager.self) private var reviewManager
    @Query(sort: \VehicleProfile.createdAt, order: .reverse) private
        var vehicles: [VehicleProfile]
    @Bindable var tracker: DriveTrackerViewModel
    @State private var cameraPosition: MapCameraPosition = .region(.demoRegion)
    @State private var selectedVehicleID: PersistentIdentifier?
    @State private var mapStyleOption: DriveMapStyleOption = .standard
    @State private var showsTraffic = true
    @State private var showsRealisticElevation = false
    @State private var isShowingVehicleForm = false
    @State private var completedSummary: DriveCompletionSummary?

    private var selectedVehicle: VehicleProfile? {
        guard let selectedVehicleID else {
            return vehicles.first
        }

        return vehicles.first { $0.persistentModelID == selectedVehicleID }
            ?? vehicles.first
    }

    private var estimatedFuelLiters: Double {
        guard let selectedVehicle else {
            return 0
        }

        let kilometers = tracker.distanceMeters / 1_000
        return kilometers * selectedVehicle.consumptionLitersPer100Kilometers
            / 100
    }

    private var estimatedFuelCost: Double {
        guard let selectedVehicle else {
            return 0
        }

        return estimatedFuelLiters * selectedVehicle.defaultFuelPricePerLiter
    }

    private var estimatedFuelText: String {
        estimatedFuelLiters.formatted(.number.precision(.fractionLength(2)))
            + " l"
    }

    private var estimatedFuelCostText: String {
        estimatedFuelCost.formatted(
            .currency(code: "EUR").precision(.fractionLength(2))
        )
    }

    private var costPerKilometerText: String {
        guard tracker.distanceMeters > 0 else {
            return "0.00 EUR/km"
        }

        let kilometers = tracker.distanceMeters / 1_000
        return (estimatedFuelCost / kilometers).formatted(
            .currency(code: "EUR").precision(.fractionLength(2))
        ) + "/km"
    }

    var body: some View {
        NavigationStack {
            ZStack {
                DriveMapView(
                    cameraPosition: $cameraPosition,
                    routeCoordinates: tracker.routeCoordinates,
                    mapStyleOption: mapStyleOption,
                    showsTraffic: showsTraffic,
                    showsRealisticElevation: showsRealisticElevation
                )

                if tracker.isTracking {
                    VStack {
                        navigationHeader
                        Spacer()
                    }
                    .padding(.horizontal, 12)
                    .padding(.top, 12)
                    .transition(.move(edge: .top).combined(with: .opacity))
                }

                VStack {
                    Spacer()

                    if tracker.isTracking {
                        navigationControls
                    } else {
                        startControls
                    }
                }
                .padding(.horizontal, 12)
                .padding(.bottom, 12)
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
            .navigationTitle(settings.text("app.title"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    mapOptionsMenu
                }
            }
            .sheet(isPresented: $isShowingVehicleForm) {
                VehicleFormView()
            }
            .sheet(item: $completedSummary) { summary in
                DriveCompletionSummaryView(summary: summary)
            }
            .task {
                tracker.prepare()
            }
            .onChange(of: tracker.currentCoordinateKey) { _, _ in
                guard let coordinate = tracker.currentLocation?.coordinate
                else {
                    return
                }

                cameraPosition = .region(
                    MKCoordinateRegion(
                        center: coordinate,
                        span: MKCoordinateSpan(
                            latitudeDelta: 0.012,
                            longitudeDelta: 0.012
                        )
                    )
                )
            }
            .animation(.snappy, value: tracker.isTracking)
        }
    }

    private var startControls: some View {
        VStack(spacing: 12) {
            DriveStatusHeader(tracker: tracker)
            vehiclePicker
            if vehicles.isEmpty {
                vehicleRequiredCard
            }
            DriveStatsGrid(tracker: tracker)
            actionButton
        }
        .padding(16)
        .background(.regularMaterial)
        .clipShape(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
        )
    }

    private var navigationHeader: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(settings.text(tracker.statusKey))
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondary)

                Text(settings.text("drive.current"))
                    .font(.title3.weight(.bold))
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(tracker.speedText)
                    .font(.title2.weight(.bold))
                    .monospacedDigit()

                Text(tracker.distanceText)
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
            }
        }
        .padding(14)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    private var navigationControls: some View {
        VStack(spacing: 12) {
            HStack(spacing: 10) {
                metricPill(
                    title: settings.text("stats.cost"),
                    value: estimatedFuelCostText,
                    systemImage: "eurosign.circle.fill"
                )

                metricPill(
                    title: settings.text("drive.metric.consumption"),
                    value: estimatedFuelText,
                    systemImage: "fuelpump.fill"
                )
            }

            HStack(spacing: 10) {
                metricPill(
                    title: settings.text("drive.metric.duration"),
                    value: tracker.durationText,
                    systemImage: "timer"
                )

                metricPill(
                    title: settings.text("drive.metric.average"),
                    value: tracker.averageSpeedText,
                    systemImage: "gauge.with.dots.needle.bottom.50percent"
                )
            }

            HStack(spacing: 8) {
                Image(systemName: "car.fill")
                    .foregroundStyle(.blue)

                Text(costSummaryText)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)

                Spacer(minLength: 0)
            }

            actionButton
        }
        .padding(14)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }

    private var vehicleRequiredCard: some View {
        Button {
            isShowingVehicleForm = true
        } label: {
            Label {
                VStack(alignment: .leading, spacing: 3) {
                    Text(settings.text("drive.vehicle_required.title"))
                        .font(.subheadline.weight(.semibold))
                    Text(
                        settings.text("drive.vehicle_required.message")
                    )
                    .font(.caption)
                    .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            } icon: {
                Image(systemName: "car.fill")
                    .foregroundStyle(.blue)
            }
        }
        .buttonStyle(.plain)
        .padding(12)
        .background(.blue.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private var costSummaryText: String {
        guard let selectedVehicle else {
            return settings.text("drive.vehicle_required.short")
        }

        return "\(selectedVehicle.name) - \(selectedVehicle.consumptionText) - "
            + "\(selectedVehicle.fuelPriceText) - \(costPerKilometerText)"
    }

    private func metricPill(
        title: String,
        value: String,
        systemImage: String
    ) -> some View {
        Label {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.secondary)
                Text(value)
                    .font(.subheadline.weight(.bold))
                    .monospacedDigit()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        } icon: {
            Image(systemName: systemImage)
                .font(.body.weight(.semibold))
                .foregroundStyle(.blue)
        }
        .padding(10)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private var mapOptionsMenu: some View {
        Menu {
            Picker(settings.text("map.style.title"), selection: $mapStyleOption)
            {
                ForEach(DriveMapStyleOption.allCases) { option in
                    Text(option.title(using: settings)).tag(option)
                }
            }

            Toggle(isOn: $showsTraffic) {
                Label(settings.text("map.traffic"), systemImage: "car.2.fill")
            }

            Toggle(isOn: $showsRealisticElevation) {
                Label(settings.text("map.3d"), systemImage: "cube.fill")
            }

            Button {
                applyCameraPerspective()
            } label: {
                Label(settings.text("map.preview"), systemImage: "view.3d")
            }
        } label: {
            Label(settings.text("map.style.title"), systemImage: "map.fill")
        }
    }

    private var vehiclePicker: some View {
        VStack(spacing: 8) {
            if vehicles.isEmpty {
                VehicleDriveCard(vehicle: nil)
            } else {
                Picker(
                    settings.text("vehicles.title"),
                    selection: $selectedVehicleID
                ) {
                    ForEach(vehicles) { vehicle in
                        Text(vehicle.name).tag(
                            Optional(vehicle.persistentModelID)
                        )
                    }
                }
                .pickerStyle(.menu)

                VehicleDriveCard(vehicle: selectedVehicle)
            }
        }
    }

    private var actionButton: some View {
        Button {
            if tracker.isTracking {
                saveCurrentSession()
            } else if selectedVehicle == nil {
                isShowingVehicleForm = true
            } else {
                tracker.start()
            }
        } label: {
            Label(
                actionButtonTitle,
                systemImage: actionButtonSystemImage
            )
            .font(.headline)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.borderedProminent)
        .controlSize(.large)
        .tint(tracker.isTracking ? .red : .blue)
    }

    private var actionButtonTitle: String {
        if tracker.isTracking {
            return settings.text("drive.action.stop")
        }

        return selectedVehicle == nil
            ? settings.text("vehicles.add")
            : settings.text("drive.action.start")
    }

    private var actionButtonSystemImage: String {
        if tracker.isTracking {
            return "stop.fill"
        }

        return selectedVehicle == nil ? "car.fill" : "play.fill"
    }

    private func saveCurrentSession() {
        let snapshot = tracker.stop()

        let session = DriveSession(
            startedAt: snapshot.startedAt,
            endedAt: snapshot.endedAt,
            distanceMeters: snapshot.distanceMeters,
            averageSpeedKilometersPerHour: snapshot
                .averageSpeedKilometersPerHour,
            vehicleName: selectedVehicle?.name ?? "",
            fuelType: selectedVehicle?.fuelType ?? .e10,
            fuelPricePerLiter: selectedVehicle?.defaultFuelPricePerLiter ?? 0,
            consumptionLitersPer100Kilometers: selectedVehicle?
                .consumptionLitersPer100Kilometers ?? 0
        )

        modelContext.insert(session)
        completedSummary = DriveCompletionSummary(session: session)

        if reviewManager.registerSuccessfulDriveSession() {
            requestReview()
        }
    }

    private func applyCameraPerspective() {
        let coordinate = tracker.currentLocation?.coordinate ?? .demoCenter
        let pitch: CGFloat = showsRealisticElevation ? 62 : 0

        cameraPosition = .camera(
            MapCamera(
                centerCoordinate: coordinate,
                distance: showsRealisticElevation ? 1_400 : 4_500,
                heading: 0,
                pitch: pitch
            )
        )
    }
}

private struct DriveCompletionSummary: Identifiable {
    let id = UUID()
    let distanceText: String
    let durationText: String
    let estimatedFuelText: String
    let estimatedFuelCostText: String
    let costPerKilometerText: String
    let vehicleName: String

    init(session: DriveSession) {
        distanceText = session.distanceText
        durationText = session.durationText
        estimatedFuelText = session.estimatedFuelText
        estimatedFuelCostText = session.estimatedFuelCostText
        costPerKilometerText = session.costPerKilometerText
        vehicleName = session.vehicleName
    }
}

private struct DriveCompletionSummaryView: View {

    @Environment(AppSettingsViewModel.self) private var settings
    let summary: DriveCompletionSummary

    var body: some View {
        NavigationStack {
            VStack(spacing: 18) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 54, weight: .semibold))
                    .foregroundStyle(.green)

                VStack(spacing: 6) {
                    Text(settings.text("drive.summary.saved"))
                        .font(.title2.weight(.bold))
                    Text(
                        summary.vehicleName.isEmpty
                            ? settings.text("drive.summary.no_vehicle")
                            : summary.vehicleName
                    )
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                }

                Grid(horizontalSpacing: 10, verticalSpacing: 10) {
                    GridRow {
                        summaryTile(
                            title: settings.text("stats.distance"),
                            value: summary.distanceText,
                            systemImage: "road.lanes"
                        )
                        summaryTile(
                            title: settings.text("drive.metric.duration"),
                            value: summary.durationText,
                            systemImage: "timer"
                        )
                    }

                    GridRow {
                        summaryTile(
                            title: settings.text("drive.metric.consumption"),
                            value: summary.estimatedFuelText,
                            systemImage: "fuelpump.fill"
                        )
                        summaryTile(
                            title: settings.text("stats.cost"),
                            value: summary.estimatedFuelCostText,
                            systemImage: "eurosign.circle.fill"
                        )
                    }
                }

                Label(
                    summary.costPerKilometerText,
                    systemImage: "gauge.with.dots.needle.bottom.50percent"
                )
                .font(.headline)
                .padding(12)
                .frame(maxWidth: .infinity)
                .background(.thinMaterial)
                .clipShape(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                )

                Spacer()
            }
            .padding(20)
            .navigationTitle(settings.text("drive.summary.title"))
            .navigationBarTitleDisplayMode(.inline)
        }
        .presentationDetents([.medium, .large])
    }

    private func summaryTile(
        title: String,
        value: String,
        systemImage: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: systemImage)
                .foregroundStyle(.blue)
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.headline)
                .monospacedDigit()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

#Preview {
    DriveView(tracker: DriveTrackerViewModel())
        .environment(AppSettingsViewModel())
        .environment(AppReviewManager())
        .modelContainer(
            for: [DriveSession.self, VehicleProfile.self],
            inMemory: true
        )
}
