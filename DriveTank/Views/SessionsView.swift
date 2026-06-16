//
//  SessionsView.swift
//  DriveTank
//
//  Created by Tufan Cakir on 16.06.26.
//

import SwiftData
import SwiftUI

struct SessionsView: View {

    @Environment(AppSettingsViewModel.self) private var settings
    @Query(sort: \DriveSession.startedAt, order: .reverse) private var sessions:
        [DriveSession]

    var body: some View {
        NavigationStack {
            Group {
                if sessions.isEmpty {
                    ContentUnavailableView(
                        settings.text("history.empty.title"),
                        systemImage: "car",
                        description: Text(
                            settings.text("history.empty.description")
                        )
                    )
                } else {
                    List {
                        Section {
                            ForEach(sessions) { session in
                                SessionRow(session: session)
                                    .listRowSeparator(.hidden)
                                    .listRowBackground(Color.clear)
                            }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle(settings.text("tab.history"))
        }
    }
}

#Preview {
    SessionsView()
        .environment(AppSettingsViewModel())
        .modelContainer(for: DriveSession.self, inMemory: true)
}
