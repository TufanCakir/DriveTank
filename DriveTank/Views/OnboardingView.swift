//
//  OnboardingView.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftUI

struct OnboardingView: View {

    @Environment(AppSettingsViewModel.self) private var settings
    let onFinish: () -> Void

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer(minLength: 12)

                Image("drive_tank_logo")
                    .resizable()
                    .scaledToFit()
                    .scaleEffect(2)

                VStack {
                    Text(settings.text("app.title"))
                        .font(.largeTitle.weight(.bold))

                    Text(
                        settings.text("onboarding.subtitle")
                    )
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                }

                VStack(spacing: 14) {
                    onboardingRow(
                        title: settings.text("onboarding.local.title"),
                        message:
                            settings.text("onboarding.local.message"),
                        systemImage: "lock.fill"
                    )

                    onboardingRow(
                        title: settings.text("onboarding.vehicle.title"),
                        message:
                            settings.text("onboarding.vehicle.message"),
                        systemImage: "car.2.fill"
                    )

                    onboardingRow(
                        title: settings.text("onboarding.drive.title"),
                        message:
                            settings.text("onboarding.drive.message"),
                        systemImage: "road.lanes"
                    )
                }

                Spacer(minLength: 12)

                Button {
                    onFinish()
                } label: {
                    Label(
                        settings.text("onboarding.start"),
                        systemImage: "arrow.right.circle.fill"
                    )
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .tint(.blue)
            }
            .padding(24)
            .navigationTitle(settings.text("app.title"))
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func onboardingRow(
        title: String,
        message: String,
        systemImage: String
    ) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: systemImage)
                .font(.title3.weight(.semibold))
                .foregroundStyle(.blue)
                .frame(width: 34, height: 34)
                .background(.blue.opacity(0.12))
                .clipShape(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)

                Text(message)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

#Preview {
    OnboardingView {}
        .environment(AppSettingsViewModel())
}
