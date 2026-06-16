//
//  FuelType.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import Foundation

enum FuelType: String, CaseIterable, Identifiable, Codable {

    case e10
    case e5
    case diesel

    var id: String { rawValue }

    func title(using settings: AppSettingsViewModel) -> String {
        settings.text("fuel.\(rawValue)")
    }
}
