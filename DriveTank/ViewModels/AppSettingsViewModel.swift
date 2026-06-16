//
//  AppSettingsViewModel.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import Observation
import SwiftUI

@MainActor
@Observable
final class AppSettingsViewModel {

    var language: AppLanguage {
        didSet {
            UserDefaults.standard.set(
                language.rawValue,
                forKey: Self.languageKey
            )
            localizer.load(language: language)
        }
    }

    var appearance: AppAppearance {
        didSet {
            UserDefaults.standard.set(
                appearance.rawValue,
                forKey: Self.appearanceKey
            )
        }
    }

    @ObservationIgnored private let localizer = AppLocalizer()

    private static let languageKey = "app.language"
    private static let appearanceKey = "app.appearance"

    init() {
        let storedLanguage = UserDefaults.standard.string(
            forKey: Self.languageKey
        )
        let storedAppearance = UserDefaults.standard.string(
            forKey: Self.appearanceKey
        )
        language = AppLanguage(rawValue: storedLanguage ?? "") ?? .german
        appearance = AppAppearance(rawValue: storedAppearance ?? "") ?? .system
        localizer.load(language: language)
    }

    var colorScheme: ColorScheme? {
        switch appearance {
        case .system:
            nil
        case .light:
            .light
        case .dark:
            .dark
        }
    }

    func text(_ key: String) -> String {
        localizer.text(for: key)
    }
}

enum AppLanguage: String, CaseIterable, Identifiable {
    case german = "de"
    case english = "en"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .german:
            "Deutsch"
        case .english:
            "English"
        }
    }
}

enum AppAppearance: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    var id: String { rawValue }

    func title(using settings: AppSettingsViewModel) -> String {
        settings.text("appearance.\(rawValue)")
    }
}
