//
//  RootView.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftData
import SwiftUI

struct RootView: View {

    @Environment(AppSettingsViewModel.self) private var settings
    @State private var tracker = DriveTrackerViewModel()
    @State private var selectedTab: AppTab = .drive

    private var searchItems: [AppSearchItem] {
        [
            AppSearchItem(
                tab: .drive,
                title: settings.text("tab.drive"),
                keywords:
                    "fahrt start stop route gps map karte navigation track"
            ),
            AppSearchItem(
                tab: .prices,
                title: settings.text("tab.prices"),
                keywords:
                    "preise sprit tanken benzin diesel e10 e5 vergleich tankstelle"
            ),
            AppSearchItem(
                tab: .vehicles,
                title: settings.text("tab.vehicles"),
                keywords: "auto fahrzeug verbrauch tank kilometerstand kosten"
            ),
            AppSearchItem(
                tab: .history,
                title: settings.text("tab.history"),
                keywords: "verlauf historie fahrten liste gespeichert"
            ),
            AppSearchItem(
                tab: .stats,
                title: settings.text("tab.stats"),
                keywords:
                    "statistik kosten liter geld spritverbrauch auswertung"
            ),
            AppSearchItem(
                tab: .settings,
                title: settings.text("tab.settings"),
                keywords:
                    "setup einstellungen sprache dark hell bewertung review"
            ),
        ]
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab(settings.text("tab.drive"), systemImage: "car", value: .drive) {
                DriveView(tracker: tracker)
            }

            Tab(
                settings.text("tab.prices"),
                systemImage: "fuelpump",
                value: .prices
            ) {
                FuelPricesView()
            }

            Tab(
                settings.text("tab.vehicles"),
                systemImage: "car.2",
                value: .vehicles
            ) {
                VehiclesView()
            }

            Tab(
                settings.text("tab.history"),
                systemImage: "list.bullet.rectangle",
                value: .history
            ) {
                SessionsView()
            }

            Tab(
                settings.text("tab.stats"),
                systemImage: "chart.bar",
                value: .stats
            ) {
                StatsView()
            }

            Tab(value: .search, role: .search) {
                AppSearchView(
                    items: searchItems,
                    selectedTab: $selectedTab
                )
            }

            Tab(
                settings.text("tab.settings"),
                systemImage: "gearshape",
                value: .settings
            ) {
                SettingsView()
            }
        }
    }
}

private enum AppTab: Hashable {
    case drive
    case prices
    case vehicles
    case history
    case stats
    case search
    case settings

    var systemImage: String {
        switch self {
        case .drive:
            "car.fill"
        case .prices:
            "fuelpump.fill"
        case .vehicles:
            "car.2.fill"
        case .history:
            "list.bullet.rectangle"
        case .stats:
            "chart.bar.fill"
        case .search:
            "magnifyingglass"
        case .settings:
            "gearshape.fill"
        }
    }
}

private struct AppSearchItem: Identifiable {
    let tab: AppTab
    let title: String
    let keywords: String

    var id: AppTab { tab }
}

private struct AppSearchView: View {
    @Environment(AppSettingsViewModel.self) private var settings
    let items: [AppSearchItem]
    @Binding var selectedTab: AppTab
    @State private var searchText = ""

    private var filteredItems: [AppSearchItem] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()

        guard !query.isEmpty else {
            return items
        }

        return items.filter {
            $0.title.lowercased().contains(query)
                || $0.keywords.lowercased().contains(query)
        }
    }

    var body: some View {
        NavigationStack {
            List(filteredItems) { item in
                Button {
                    selectedTab = item.tab
                    searchText = ""
                } label: {
                    Label(item.title, systemImage: item.tab.systemImage)
                }
            }
            .navigationTitle(settings.text("search.title"))
            .searchable(
                text: $searchText,
                placement: .toolbar,
                prompt: settings.text("search.prompt")
            )
            .onSubmit(of: .search) {
                if let firstMatch = filteredItems.first {
                    selectedTab = firstMatch.tab
                    searchText = ""
                }
            }
        }
    }
}

#Preview {
    RootView()
        .environment(AppSettingsViewModel())
        .environment(AppReviewManager())
        .modelContainer(
            for: [DriveSession.self, FuelPriceEntry.self, VehicleProfile.self],
            inMemory: true
        )
}
