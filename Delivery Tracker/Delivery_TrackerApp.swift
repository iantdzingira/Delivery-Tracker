//
//  Delivery_TrackerApp.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 13/10/2025.
//

import SwiftUI
import SwiftData

@main
struct Delivery_TrackerApp: App {
    var body: some Scene {
        WindowGroup {
            RoutesListView()
        }
        .modelContainer(for: [Route.self, Stop.self, Parcel.self, FarmingInput.self])
    }
}
