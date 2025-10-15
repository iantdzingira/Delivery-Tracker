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
    @AppStorage("onboardingComplete") var onboardingComplete: Bool = false
   
    let modelContainer: ModelContainer
    init() {
        do {
            modelContainer = try ModelContainer(for: Route.self, Stop.self, Parcel.self, FarmingInput.self)
        } catch {
            fatalError("Failed to create ModelContainer for Delivery-Tracker: \(error.localizedDescription)")
        }
    }

    var body: some Scene {
        WindowGroup {
            if onboardingComplete {
               
                RoutesListView()
                    .modelContainer(modelContainer)             } else {
                OnboardingView()
            }
        }
    }
}
