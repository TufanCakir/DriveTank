//
//  DriveTankApp.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftData
import SwiftUI

@main
struct DriveTankApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [
            DriveSession.self, FuelPriceEntry.self, VehicleProfile.self,
        ])
    }
}
