//
//  Delivery_TrackerApp.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 13/10/2025.
//
import SwiftUI
import SwiftData

@main
struct LogiSwiftApp: App {
  
    @AppStorage("onboardingComplete") var onboardingComplete: Bool = false
    @AppStorage("appTheme") var appTheme: String = "light"
    @Environment(\.colorScheme) var systemColorScheme
    
    let modelContainer: ModelContainer
    
    var effectiveColorScheme: ColorScheme? {
        appTheme == "system" ? nil : (appTheme == "dark" ? .dark : .light)
    }
    
    init() {
        let schema = Schema([Route.self, Stop.self, Parcel.self, FarmingInput.self])
        let config = ModelConfiguration()
        
        do {
            modelContainer = try ModelContainer(for: schema, configurations: [config])
        } catch {
            fatalError("Failed to initialize SwiftData ModelContainer: \(error.localizedDescription)")
        }
    }

    var body: some Scene {
        WindowGroup {
            Group {
                if onboardingComplete {
       
                    MainTabView()
                } else {
          
                    OnboardingView()
                }
            }
      
            .preferredColorScheme(effectiveColorScheme)
        }
        .modelContainer(modelContainer)
    }
}
