//
//  VehicleFormView.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftData
import SwiftUI

struct VehicleFormView: View {

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Environment(AppSettingsViewModel.self) private var settings

    @State private var name = ""
    @State private var fuelType: FuelType = .e10
    @State private var consumptionLitersPer100Kilometers = 6.8
    @State private var tankCapacityLiters = 50.0
    @State private var odometerKilometers = 0.0
    @State private var defaultFuelPricePerLiter = 1.75

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField(settings.text("vehicles.name"), text: $name)

                    Picker(settings.text("fuel.title"), selection: $fuelType) {
                        ForEach(FuelType.allCases) { fuelType in
                            Text(fuelType.title(using: settings)).tag(fuelType)
                        }
                    }
                }

                Section {
                    LabeledContent(settings.text("vehicles.consumption")) {
                        TextField(
                            settings.text("vehicles.consumption"),
                            value: $consumptionLitersPer100Kilometers,
                            format: .number.precision(.fractionLength(1))
                        )
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                    }

                    LabeledContent(settings.text("vehicles.tank")) {
                        TextField(
                            settings.text("vehicles.tank"),
                            value: $tankCapacityLiters,
                            format: .number.precision(.fractionLength(1))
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

                    LabeledContent(settings.text("fuel.price")) {
                        TextField(
                            settings.text("fuel.price"),
                            value: $defaultFuelPricePerLiter,
                            format: .number.precision(.fractionLength(3))
                        )
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                    }
                }
            }
            .navigationTitle(settings.text("vehicles.add"))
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
                        name.trimmingCharacters(in: .whitespacesAndNewlines)
                            .isEmpty
                    )
                }
            }
        }
    }

    private func save() {
        let vehicle = VehicleProfile(
            name: name.trimmingCharacters(in: .whitespacesAndNewlines),
            fuelType: fuelType,
            consumptionLitersPer100Kilometers:
                consumptionLitersPer100Kilometers,
            tankCapacityLiters: tankCapacityLiters,
            odometerKilometers: odometerKilometers,
            defaultFuelPricePerLiter: defaultFuelPricePerLiter
        )

        modelContext.insert(vehicle)
        dismiss()
    }
}
