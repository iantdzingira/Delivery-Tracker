//
//  OnboardingView.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 15/10/2025.
//


import SwiftUI

struct OnboardingView: View {
    @AppStorage("onboardingComplete") var onboardingComplete: Bool = false
    @State private var currentPage = 0

    var body: some View {
        VStack {
            TabView(selection: $currentPage) {
                WelcomeView()
                    .tag(0)
                
                ThemeSelectionView()
                    .tag(1)
                
                UserDetailsView(onboardingComplete: $onboardingComplete) // Pass binding
                    .tag(2)
                
                LegalConsentView(onboardingComplete: $onboardingComplete) // Pass binding
                    .tag(3)
            }
            .tabViewStyle(.page(indexDisplayMode: .never)) // Hide default dots

            // Custom Pagination Dots (Matches WelcomeView style)
            HStack(spacing: 12) {
                ForEach(0..<4, id: \.self) { index in
                    Capsule()
                        .fill(index == currentPage ? Color.logiSwiftAccent : Color.textSecondary.opacity(0.4))
                        .frame(width: index == currentPage ? 24 : 8, height: 8)
                }
            }
            .animation(.easeInOut(duration: 0.3), value: currentPage)
            .padding(.bottom, 50) // Adjust padding as needed
        }
        .background(Color.backgroundPrimary.ignoresSafeArea())
    }
}

#Preview {
    OnboardingView()
}
