//
//  OnboardingView.swift
//  LogiSwiftApp
//
//  Created by Ian. T. Dzingira on 15/10/2025.
//
import SwiftUI

struct OnboardingView: View {
    @AppStorage("onboardingComplete") var onboardingComplete: Bool = false
    @AppStorage("appTheme") var appTheme: String = "light"
    @State private var currentPage = 0
    
    private let totalPages = 4
    private let dotAnimationDuration = 0.3
    private let pageTransitionDuration = 0.4
    
    var effectiveColorScheme: ColorScheme? {
        switch appTheme {
        case "dark": return .dark
        case "light": return .light
        default: return nil
        }
    }
    
    var body: some View {
        ZStack {
            backgroundColor
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
  
                TabView(selection: $currentPage) {
                    WelcomeView(currentPage: $currentPage)
                        .tag(0)
                    
                    ThemeSelectionView()
                        .tag(1)
                    
                    UserDetailsView(onboardingComplete: $onboardingComplete, currentPage: $currentPage)
                        .tag(2)
                    
                    LegalConsentView(onboardingComplete: $onboardingComplete)
                        .tag(3)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .ignoresSafeArea()
                .animation(.easeInOut(duration: pageTransitionDuration), value: currentPage)
                
                pageIndicator
                    .padding(.bottom, 20)
                    .padding(.horizontal)
            }
        }
        .preferredColorScheme(effectiveColorScheme)
    }
    
    private var backgroundColor: some View {
        Group {
            if effectiveColorScheme == .dark {
                Color(.systemBackground)
            } else {
                Color(.systemGroupedBackground)
            }
        }
    }
    
    private var pageIndicator: some View {
        HStack(spacing: 12) {
            ForEach(0..<totalPages, id: \.self) { index in
                PageIndicatorDot(
                    isSelected: index == currentPage,
                    index: index,
                    currentPage: $currentPage
                )
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Page indicator")
        .accessibilityValue("Page \(currentPage + 1) of \(totalPages)")
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment:
                if currentPage < totalPages - 1 {
                    currentPage += 1
                }
            case .decrement:
                if currentPage > 0 {
                    currentPage -= 1
                }
            @unknown default:
                break
            }
        }
    }
}

// MARK: - Page Indicator Dot Component

struct PageIndicatorDot: View {
    let isSelected: Bool
    let index: Int
    @Binding var currentPage: Int
    
    var body: some View {
        Capsule()
            .fill(fillColor)
            .frame(width: isSelected ? 24 : 8, height: 8)
            .onTapGesture {
                withAnimation(.easeInOut(duration: 0.3)) {
                    currentPage = index
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Page \(index + 1)")
            .accessibilityAddTraits(isSelected ? .isSelected : [])
            .accessibilityHint("Double tap to navigate to this page")
            .offset(x: 0, y: 30)
    }
    
    private var fillColor: Color {
        isSelected ? Color.logiSwiftAccent : Color.textSecondary.opacity(0.4)
    }
}

extension AnyTransition {
    static var onboardingTransition: AnyTransition {
        .asymmetric(
            insertion: .opacity.combined(with: .scale(scale: 0.95)),
            removal: .opacity.combined(with: .scale(scale: 1.05))
        )
    }
}
#Preview {
    OnboardingView()
}
