//
//  LegalConsentView.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 15/10/2025.
//


import SwiftUI

struct LegalConsentView: View {
    @State private var agreedToTerms: Bool = false
    @Binding var onboardingComplete: Bool // Binding to mark onboarding as done

    var body: some View {
        ZStack {
            Color.backgroundPrimary.ignoresSafeArea()
            LinearGradient(
                colors: [.logiSwiftPrimary.opacity(0.03), .logiSwiftAccent.opacity(0.03)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Spacer()
                
                VStack(alignment: .leading, spacing: 20) {
                    Text("By clicking the checkmark, you agree to the LogiSwift Terms & Conditions and Privacy Policy. You consent to the collection and use of your data for service functionality, delivery tracking, and app improvement. LogiSwift ensures your information is handled securely and will never be shared with unauthorized parties.")
                        .font(.body)
                        .foregroundColor(.textPrimary)
                    
                    Text("You can review the full Terms & Conditions and Privacy Policy at any time in Settings → Legal.")
                        .font(.subheadline)
                        .foregroundColor(.textSecondary)
                }
                .padding(.horizontal, 20)
                
                // Terms & Conditions Checkbox
                Button {
                    agreedToTerms.toggle()
                } label: {
                    HStack {
                        Image(systemName: agreedToTerms ? "checkmark.square.fill" : "square")
                            .font(.title2)
                            .foregroundColor(agreedToTerms ? .logiSwiftAccent : .textSecondary)
                        Text("Agree to terms & Policies and Privacy Policy.")
                            .foregroundColor(.textPrimary)
                            .font(.subheadline)
                        Spacer()
                    }
                }
                .padding(.horizontal, 20)
                
                // Continue Button
                Button {
                    if agreedToTerms {
                        onboardingComplete = true // Mark onboarding as complete
                        // Additional logic to navigate to the main app goes here
                    }
                } label: {
                    Text("Continue")
                        .font(.headline)
                        .foregroundColor(.backgroundPrimary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(agreedToTerms ? Color.logiSwiftAccent : Color.gray.opacity(0.5))
                        )
                }
                .disabled(!agreedToTerms) // Disable button until terms are agreed
                .padding(.horizontal, 20)
                
                Spacer()
            }
            .padding(.horizontal)
            .padding(.top, 50)
        }
    }
}

#Preview {
    LegalConsentView(onboardingComplete: .constant(false))
}