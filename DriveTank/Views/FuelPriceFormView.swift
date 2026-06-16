//
//  FuelPriceFormView.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import StoreKit
import SwiftData
import SwiftUI

struct FuelPriceFormView: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Environment(\.requestReview) private var requestReview
    @Environment(AppSettingsViewModel.self) private var settings
    @Environment(AppReviewManager.self) private var reviewManager

    @State private var stationName = ""
    @State private var fuelType: FuelType
    @State private var pricePerLiter = 1.75
    @State private var liters = 40.0
    @State private var odometerKilometers = 0.0
    @State private var notes = ""

    init(defaultFuelType: FuelType) {
        _fuelType = State(initialValue: defaultFuelType)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField(settings.text("fuel.station"), text: $stationName)

                    Picker(settings.text("fuel.title"), selection: $fuelType) {
                        ForEach(FuelType.allCases) { fuelType in
                            Text(fuelType.title(using: settings)).tag(fuelType)
                        }
                    }
                }

                Section {
                    LabeledContent(settings.text("fuel.price")) {
                        TextField(
                            settings.text("fuel.price"),
                            value: $pricePerLiter,
                            format: .number.precision(.fractionLength(3))
                        )
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                    }

                    LabeledContent(settings.text("fuel.liters")) {
                        TextField(
                            settings.text("fuel.liters"),
                            value: $liters,
                            format: .number.precision(.fractionLength(2))
                        )
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                    }

                    LabeledContent(settings.text("fuel.odometer")) {
                        TextField(
                            settings.text("fuel.odometer"),
                            value: $odometerKilometers,
                            format: .number.precision(.fractionLength(0))
                        )
                        .keyboardType(.numberPad)
                        .multilineTextAlignment(.trailing)
                    }
                }

                Section {
                    TextField(
                        settings.text("fuel.notes"),
                        text: $notes,
                        axis: .vertical
                    )
                    .lineLimit(3, reservesSpace: true)
                }
            }
            .navigationTitle(settings.text("fuel.add"))
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(settings.text("common.cancel")) {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button(settings.text("fuel.save")) {
                        save()
                    }
                    .disabled(
                        stationName.trimmingCharacters(
                            in: .whitespacesAndNewlines
                        ).isEmpty
                    )
                }
            }
        }
    }

    private func save() {
        let entry = FuelPriceEntry(
            stationName: stationName.trimmingCharacters(
                in: .whitespacesAndNewlines
            ),
            fuelType: fuelType,
            pricePerLiter: pricePerLiter,
            liters: liters,
            odometerKilometers: odometerKilometers,
            notes: notes
        )

        modelContext.insert(entry)

        if reviewManager.registerSuccessfulFuelPriceEntry() {
            requestReview()
        }

        dismiss()
    }
}
