//
//  UserDetailsView.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 15/10/2025.
//


import SwiftUI

struct UserDetailsView: View {
    @AppStorage("userName") var userName: String = ""
    @AppStorage("userDescription") var userDescription: String = ""
    @AppStorage("userAddress") var userAddress: String = ""
    @AppStorage("userType") var userType: String = "Manager" // "Manager" or "Driver"

    @Binding var onboardingComplete: Bool // This will be used by the last screen to complete onboarding

    var body: some View {
        ZStack {
            Color.backgroundPrimary.ignoresSafeArea()
            LinearGradient(
                colors: [.logiSwiftPrimary.opacity(0.03), .logiSwiftAccent.opacity(0.03)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Spacer()
                
                Text("Add Your Details")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(.textPrimary)
                    .padding(.bottom, 10)
                
                // User Type Segmented Control
                VStack(alignment: .leading, spacing: 5) {
                    Text("User Type")
                        .font(.caption)
                        .foregroundColor(.textSecondary)
                        .padding(.leading, 10)
                    
                    HStack(spacing: 0) {
                        Button {
                            userType = "Manager"
                        } label: {
                            Text("Manager")
                                .font(.headline)
                                .foregroundColor(userType == "Manager" ? .textPrimary : .textSecondary)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(userType == "Manager" ? Color.gray.opacity(0.3) : Color.clear)
                        }
                        .cornerRadius(10)
                        
                        Button {
                            userType = "Driver"
                        } label: {
                            Text("Driver")
                                .font(.headline)
                                .foregroundColor(userType == "Driver" ? .backgroundPrimary : .textPrimary)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(userType == "Driver" ? Color.logiSwiftPrimary : Color.clear)
                        }
                        .cornerRadius(10)
                    }
                    .background(RoundedRectangle(cornerRadius: 15).fill(Color.gray.opacity(0.2)))
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )
                }
                .padding(.horizontal)
                
                // Input Fields
                CustomTextField(placeholder: "Enter Name", text: $userName)
                CustomTextField(placeholder: "Add a short description...", text: $userDescription, isMultiline: true)
                CustomTextField(placeholder: "Enter Address", text: $userAddress)
                
                Spacer()
            }
            .padding(.horizontal)
            .padding(.top, 50)
        }
    }
}

// Custom Text Field to match the design
struct CustomTextField: View {
    var placeholder: String
    @Binding var text: String
    var isMultiline: Bool = false
    
    var body: some View {
        Group {
            if isMultiline {
                TextEditor(text: $text)
                    .scrollContentBackground(.hidden) // Hide default background
                    .padding(.horizontal)
                    .padding(.vertical, 10)
                    .frame(height: 100) // Fixed height for multiline
                    .background(RoundedRectangle(cornerRadius: 15).fill(Color.gray.opacity(0.2)))
                    .overlay(
                        Text(text.isEmpty ? placeholder : "")
                            .foregroundColor(.textSecondary.opacity(0.7))
                            .padding(.horizontal)
                            .allowsHitTesting(false), // Allow touches to pass through to TextEditor
                        alignment: .topLeading
                    )
            } else {
                TextField(placeholder, text: $text)
                    .padding(.horizontal)
                    .padding(.vertical, 12)
                    .background(RoundedRectangle(cornerRadius: 15).fill(Color.gray.opacity(0.2)))
            }
        }
        .foregroundColor(.textPrimary)
        .font(.body)
        .padding(.horizontal)
    }
}


#Preview {
    UserDetailsView(onboardingComplete: .constant(false))
}