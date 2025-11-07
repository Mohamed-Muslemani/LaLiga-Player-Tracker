//
//  LaLigaPlayerTrackerApp.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-09-17.
//

import SwiftData
import SwiftUI

@main
struct LaLigaPlayerTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            MainView()
        }.modelContainer(for: FavouritePlayer.self)
    }
}
