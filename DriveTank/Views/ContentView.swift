//
//  ContentView.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftData
import SwiftUI

struct ContentView: View {

    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding =
        false
    @State private var settings = AppSettingsViewModel()
    @State private var reviewManager = AppReviewManager()

    var body: some View {
        RootView()
            .environment(settings)
            .environment(reviewManager)
            .preferredColorScheme(settings.colorScheme)
            .fullScreenCover(isPresented: onboardingBinding) {
                OnboardingView {
                    hasCompletedOnboarding = true
                }
                .environment(settings)
            }
    }

    private var onboardingBinding: Binding<Bool> {
        Binding {
            !hasCompletedOnboarding
        } set: { isPresented in
            if !isPresented {
                hasCompletedOnboarding = true
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(
            for: [DriveSession.self, FuelPriceEntry.self, VehicleProfile.self],
            inMemory: true
        )
}
