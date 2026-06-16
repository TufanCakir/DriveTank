//
//  SettingsView.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import StoreKit
import SwiftUI

struct SettingsView: View {

    @Environment(\.requestReview) private var requestReview
    @Environment(AppSettingsViewModel.self) private var settings

    var body: some View {
        @Bindable var settings = settings

        NavigationStack {
            List {
                Section(settings.text("settings.appearance")) {
                    Picker(
                        settings.text("settings.appearance"),
                        selection: $settings.appearance
                    ) {
                        ForEach(AppAppearance.allCases) { appearance in
                            Text(appearance.title(using: settings)).tag(
                                appearance
                            )
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section(settings.text("settings.language")) {
                    Picker(
                        settings.text("settings.language"),
                        selection: $settings.language
                    ) {
                        ForEach(AppLanguage.allCases) { language in
                            Text(language.displayName).tag(language)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section(settings.text("settings.app")) {
                    Label(
                        settings.text("settings.offline"),
                        systemImage: "iphone"
                    )
                    Label(
                        settings.text("settings.no_api"),
                        systemImage: "network.slash"
                    )
                    Label(
                        settings.text("settings.frameworks"),
                        systemImage: "apple.logo"
                    )
                }

                Section(settings.text("review.title")) {
                    Button {
                        requestReview()
                    } label: {
                        Label(
                            settings.text("review.action"),
                            systemImage: "star.bubble.fill"
                        )
                    }

                    Text(settings.text("review.note"))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Section(settings.text("settings.location")) {
                    Text(settings.text("settings.location_note"))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle(settings.text("settings.title"))
        }
    }
}
