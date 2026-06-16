//
//  FuelPricesView.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftData
import SwiftUI

struct FuelPricesView: View {

    @Environment(AppSettingsViewModel.self) private var settings
    @Query(sort: \FuelPriceEntry.pricePerLiter) private var entries:
        [FuelPriceEntry]
    @State private var selectedFuelType: FuelType = .e10
    @State private var isShowingForm = false

    private var filteredEntries: [FuelPriceEntry] {
        entries
            .filter { $0.fuelType == selectedFuelType }
            .sorted { $0.pricePerLiter < $1.pricePerLiter }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 14) {
                Picker(
                    settings.text("fuel.title"),
                    selection: $selectedFuelType
                ) {
                    ForEach(FuelType.allCases) { fuelType in
                        Text(fuelType.title(using: settings)).tag(fuelType)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                if let bestEntry = filteredEntries.first {
                    FuelPriceSummaryCard(entry: bestEntry)
                        .padding(.horizontal)
                }

                if filteredEntries.isEmpty {
                    ContentUnavailableView(
                        settings.text("fuel.empty"),
                        systemImage: "fuelpump",
                        description: Text(settings.text("fuel.add"))
                    )
                } else {
                    List {
                        ForEach(filteredEntries) { entry in
                            FuelPriceRow(entry: entry)
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle(settings.text("fuel.title"))
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isShowingForm = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel(settings.text("fuel.add"))
                }
            }
            .sheet(isPresented: $isShowingForm) {
                FuelPriceFormView(defaultFuelType: selectedFuelType)
            }
        }
    }
}

#Preview {
    FuelPricesView()
        .environment(AppSettingsViewModel())
        .modelContainer(for: FuelPriceEntry.self, inMemory: true)
}
