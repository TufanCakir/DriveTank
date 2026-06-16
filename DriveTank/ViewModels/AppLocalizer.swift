//
//  AppLocalizer.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import Foundation

final class AppLocalizer {

    private var strings: [String: String] = [:]

    func load(language: AppLanguage) {
        let fallback =
            Self.fallbackStrings[language] ?? Self.fallbackStrings[.german]
            ?? [:]

        guard
            let url = Bundle.main.url(
                forResource: language.rawValue,
                withExtension: "json",
                subdirectory: "Localizations"
            )
                ?? Bundle.main.url(
                    forResource: language.rawValue,
                    withExtension: "json",
                    subdirectory: "Resources/Localizations"
                )
        else {
            strings = fallback
            return
        }

        do {
            let data = try Data(contentsOf: url)
            strings = try JSONDecoder().decode(
                [String: String].self,
                from: data
            )
        } catch {
            strings = fallback
        }
    }

    func text(for key: String) -> String {
        strings[key] ?? Self.fallbackStrings[.german]?[key] ?? key
    }
}

extension AppLocalizer {
    fileprivate static let fallbackStrings: [AppLanguage: [String: String]] = [
        .german: [
            "tab.drive": "Fahrt",
            "tab.prices": "Preise",
            "tab.vehicles": "Autos",
            "tab.history": "Verlauf",
            "tab.stats": "Stats",
            "tab.settings": "Setup",
            "app.title": "DriveTank",
            "onboarding.subtitle":
                "Dein offline Fahrtenbuch für Kilometer, Spritverbrauch und Kosten.",
            "onboarding.local.title": "Alles lokal",
            "onboarding.local.message":
                "Keine Anmeldung, keine Cloud und keine externe API.",
            "onboarding.vehicle.title": "Fahrzeug anlegen",
            "onboarding.vehicle.message":
                "Trage Verbrauch, Spritart und Preis pro Liter selbst ein.",
            "onboarding.drive.title": "Fahrt starten",
            "onboarding.drive.message":
                "DriveTank rechnet Kilometer, Liter, Kosten und Euro pro Kilometer.",
            "onboarding.start": "Loslegen",
            "fuel.title": "Preise vergleichen",
            "fuel.add": "Preis eintragen",
            "fuel.best": "Bester Preis",
            "fuel.empty": "Noch keine Preise gespeichert.",
            "fuel.station": "Tankstelle",
            "fuel.price": "Preis pro Liter",
            "fuel.liters": "Liter",
            "fuel.odometer": "Kilometerstand",
            "fuel.notes": "Notiz",
            "fuel.save": "Speichern",
            "fuel.e10": "E10",
            "fuel.e5": "E5",
            "fuel.diesel": "Diesel",
            "settings.title": "Setup",
            "settings.appearance": "Darstellung",
            "settings.language": "Sprache",
            "settings.app": "App",
            "settings.location": "Standort",
            "settings.offline": "Offline, lokal gespeichert",
            "settings.no_api": "Keine externe API",
            "settings.frameworks":
                "Apple-Frameworks: SwiftUI, MapKit, CoreLocation, SwiftData",
            "settings.location_note":
                "Aktiviere den Standortzugriff, damit DriveTank deine Fahrten aufzeichnen und Entfernungen berechnen kann.",
            "appearance.system": "System",
            "appearance.light": "Hell",
            "appearance.dark": "Dunkel",
            "common.cancel": "Abbrechen",
            "history.empty.title": "Noch keine Fahrten",
            "history.empty.description":
                "Starte eine Fahrt, um sie lokal auf diesem iPhone zu speichern.",
            "drive.title.ready": "Bereit für die nächste Fahrt",
            "drive.title.active": "Fahrt läuft",
            "drive.status.offline": "Offline-Fahrten lokal speichern",
            "drive.status.missing_location_description":
                "Standort-Beschreibung in Xcode Info eintragen",
            "drive.status.gps_active": "GPS-Tracking aktiv",
            "drive.status.saved": "Fahrt gespeichert",
            "drive.status.location_ready": "Standort bereit",
            "drive.status.location_disabled": "Standort ist deaktiviert",
            "drive.status.location_failed":
                "Standort konnte nicht geladen werden",
            "drive.status.missing_location_during_drive":
                "Fahrt läuft ohne GPS, Info.plist-Key fehlt",
            "drive.current": "Aktuelle Fahrt",
            "drive.action.start": "Fahrt starten",
            "drive.action.stop": "Fahrt beenden",
            "drive.metric.duration": "Dauer",
            "drive.metric.speed": "Tempo",
            "drive.metric.average": "Schnitt",
            "drive.metric.consumption": "Verbrauch",
            "drive.vehicle_required.title": "Auto zuerst anlegen",
            "drive.vehicle_required.message":
                "Dann kann DriveTank Liter, Kosten und Euro pro Kilometer berechnen.",
            "drive.vehicle_required.short":
                "Lege ein Fahrzeug mit Verbrauch und Preis an.",
            "drive.summary.title": "Zusammenfassung",
            "drive.summary.saved": "Fahrt gespeichert",
            "drive.summary.no_vehicle": "Ohne Fahrzeug",
            "vehicles.title": "Autos",
            "vehicles.add": "Auto hinzufügen",
            "vehicles.name": "Name",
            "vehicles.consumption": "Verbrauch",
            "vehicles.tank": "Tankgröße",
            "vehicles.empty.title": "Noch kein Auto",
            "vehicles.empty.description":
                "Lege ein Auto an, damit DriveTank Kosten und Spritverbrauch berechnen kann.",
            "vehicles.no_selection": "Kein Auto ausgewählt",
            "vehicles.no_selection_hint": "Lege im Tab Autos ein Fahrzeug an.",
            "stats.title": "Statistik",
            "stats.distance": "Strecke",
            "stats.cost": "Kosten",
            "stats.fuel": "Sprit",
            "stats.cost_per_km": "Kosten/km",
            "map.style.title": "Kartenstil",
            "map.style.standard": "Standard",
            "map.style.satellite": "Satellit",
            "map.style.hybrid": "Hybrid",
            "map.traffic": "Verkehr",
            "map.3d": "3D-Ansicht",
            "map.preview": "Perspektive anzeigen",
            "search.prompt": "Funktionen suchen",
            "search.title": "Suchen",
            "review.title": "Unterstützen",
            "review.action": "App bewerten",
            "review.note":
                "Wenn dir DriveTank hilft, kannst du die App mit einer Bewertung unterstützen.",
        ],
        .english: [
            "tab.drive": "Drive",
            "tab.prices": "Prices",
            "tab.vehicles": "Cars",
            "tab.history": "History",
            "tab.stats": "Stats",
            "tab.settings": "Setup",
            "app.title": "DriveTank",
            "onboarding.subtitle":
                "Your offline logbook for mileage, fuel usage, and costs.",
            "onboarding.local.title": "Everything local",
            "onboarding.local.message":
                "No account, no cloud, and no external API.",
            "onboarding.vehicle.title": "Add a car",
            "onboarding.vehicle.message":
                "Enter consumption, fuel type, and price per liter yourself.",
            "onboarding.drive.title": "Start driving",
            "onboarding.drive.message":
                "DriveTank calculates mileage, liters, costs, and euros per kilometer.",
            "onboarding.start": "Get started",
            "fuel.title": "Compare prices",
            "fuel.add": "Add price",
            "fuel.best": "Best price",
            "fuel.empty": "No prices saved yet.",
            "fuel.station": "Station",
            "fuel.price": "Price per liter",
            "fuel.liters": "Liters",
            "fuel.odometer": "Odometer",
            "fuel.notes": "Note",
            "fuel.save": "Save",
            "fuel.e10": "E10",
            "fuel.e5": "E5",
            "fuel.diesel": "Diesel",
            "settings.title": "Setup",
            "settings.appearance": "Appearance",
            "settings.language": "Language",
            "settings.app": "App",
            "settings.location": "Location",
            "settings.offline": "Offline, stored locally",
            "settings.no_api": "No external API",
            "settings.frameworks":
                "Apple frameworks: SwiftUI, MapKit, CoreLocation, SwiftData",
            "settings.location_note":
                "Enable location access so DriveTank can record your drives and calculate distances.",
            "appearance.system": "System",
            "appearance.light": "Light",
            "appearance.dark": "Dark",
            "common.cancel": "Cancel",
            "history.empty.title": "No drives yet",
            "history.empty.description":
                "Start a drive to save it locally on this iPhone.",
            "drive.title.ready": "Ready for the next drive",
            "drive.title.active": "Drive in progress",
            "drive.status.offline": "Save offline drives locally",
            "drive.status.missing_location_description":
                "Add the location usage description in Xcode Info",
            "drive.status.gps_active": "GPS tracking active",
            "drive.status.saved": "Drive saved",
            "drive.status.location_ready": "Location ready",
            "drive.status.location_disabled": "Location is disabled",
            "drive.status.location_failed": "Location could not be loaded",
            "drive.status.missing_location_during_drive":
                "Drive running without GPS; Info.plist key is missing",
            "drive.current": "Current drive",
            "drive.action.start": "Start drive",
            "drive.action.stop": "End drive",
            "drive.metric.duration": "Duration",
            "drive.metric.speed": "Speed",
            "drive.metric.average": "Average",
            "drive.metric.consumption": "Consumption",
            "drive.vehicle_required.title": "Add a car first",
            "drive.vehicle_required.message":
                "Then DriveTank can calculate liters, costs, and euros per kilometer.",
            "drive.vehicle_required.short":
                "Add a car with consumption and price.",
            "drive.summary.title": "Summary",
            "drive.summary.saved": "Drive saved",
            "drive.summary.no_vehicle": "No car",
            "vehicles.title": "Cars",
            "vehicles.add": "Add car",
            "vehicles.name": "Name",
            "vehicles.consumption": "Consumption",
            "vehicles.tank": "Tank size",
            "vehicles.empty.title": "No car yet",
            "vehicles.empty.description":
                "Add a car so DriveTank can calculate cost and fuel usage.",
            "vehicles.no_selection": "No car selected",
            "vehicles.no_selection_hint": "Create a car in the Cars tab.",
            "stats.title": "Stats",
            "stats.distance": "Distance",
            "stats.cost": "Cost",
            "stats.fuel": "Fuel",
            "stats.cost_per_km": "Cost/km",
            "map.style.title": "Map style",
            "map.style.standard": "Standard",
            "map.style.satellite": "Satellite",
            "map.style.hybrid": "Hybrid",
            "map.traffic": "Traffic",
            "map.3d": "3D view",
            "map.preview": "Show perspective",
            "search.prompt": "Search features",
            "search.title": "Search",
            "review.title": "Support",
            "review.action": "Rate app",
            "review.note":
                "If DriveTank helps you, you can support the app with a rating.",
        ],
    ]
}
