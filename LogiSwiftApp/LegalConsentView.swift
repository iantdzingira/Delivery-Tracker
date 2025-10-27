//
//  LegalConsentView.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 15/10/2025.
//
import SwiftUI

struct LegalConsentView: View {
    @State private var agreedToTerms: Bool = false
    @Binding var onboardingComplete: Bool
    
    var body: some View {
        ZStack {
            Color.backgroundPrimary.ignoresSafeArea()
            
            VStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 25) {
                    
                    Text("By clicking the checkmark, you agree to the LogiSwift **Terms & Conditions** and **Privacy Policy**. You consent to the collection and use of your data for service functionality, delivery tracking, and app improvement. LogiSwift ensures your information is handled securely and will never be shared with unauthorized parties.")
                        .font(.body)
                        .foregroundColor(.textPrimary)
                    
                    Text("You can review the full Terms & Conditions and Privacy Policy at any time in **Settings → Legal**.")
                        .font(.body)
                        .foregroundColor(.textPrimary)
                }
                .multilineTextAlignment(.leading)
                .padding(.horizontal, 40)
                
                Spacer()
                
                VStack(spacing: 20) {
                    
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
                    .padding(.horizontal, 40)
                    .buttonStyle(PlainButtonStyle())
                    
                    Button {
                        if agreedToTerms {
                            
                            onboardingComplete = true
                        }
                    } label: {
                        Text("Continue")
                            .font(.headline)
                            .foregroundColor(.backgroundPrimary)
                            .frame(maxWidth: 260)
                            .padding(.vertical, 15)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(agreedToTerms ? Color.logiSwiftAccent : Color.gray.opacity(0.5))
                            )
                    }
                    .disabled(!agreedToTerms)
                }
                .padding(.bottom, 80)
            }
            .padding(.top, 80)
        }
    }
}

#Preview {
    LegalConsentView(onboardingComplete: .constant(false))
}
