//
//  VehiclesView.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftData
import SwiftUI

struct VehiclesView: View {

    @Environment(AppSettingsViewModel.self) private var settings
    @Query(sort: \VehicleProfile.createdAt, order: .reverse) private
        var vehicles: [VehicleProfile]
    @State private var isShowingForm = false

    var body: some View {
        NavigationStack {
            Group {
                if vehicles.isEmpty {
                    ContentUnavailableView(
                        settings.text("vehicles.empty.title"),
                        systemImage: "car",
                        description: Text(
                            settings.text("vehicles.empty.description")
                        )
                    )
                } else {
                    List {
                        ForEach(vehicles) { vehicle in
                            VehicleRow(vehicle: vehicle)
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle(settings.text("vehicles.title"))
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isShowingForm = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel(settings.text("vehicles.add"))
                }
            }
            .sheet(isPresented: $isShowingForm) {
                VehicleFormView()
            }
        }
    }
}

#Preview {
    VehiclesView()
        .environment(AppSettingsViewModel())
        .modelContainer(for: VehicleProfile.self, inMemory: true)
}
