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
    @AppStorage("userType") var userType: String = "Manager"

    @Binding var onboardingComplete: Bool
    @Binding var currentPage: Int

    private let nextPageIndex = 3
    
    private var isFormValid: Bool {
        !userName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !userAddress.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        ZStack {
            Color.backgroundPrimary.ignoresSafeArea()
            
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 20) {
                        
                        Text("Add Your Details")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundColor(.textPrimary)
                            .padding(.bottom, 10)
                        
                        VStack(alignment: .leading, spacing: 5) {
                            Text("User Type")
                                .font(.headline)
                                .foregroundColor(.black)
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
                                        .background(userType == "Manager" ? Color.green.opacity(0.5) : Color.clear)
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
                        
                        // MARK: Input Fields
                        CustomTextField(placeholder: "Enter Name", text: $userName)
                        
                        // Set minimum height for multiline text editor
                        CustomTextField(placeholder: "Add a short description...", text: $userDescription, isMultiline: true)
                            .frame(minHeight: 100)
                        
                        CustomTextField(placeholder: "Enter Address", text: $userAddress)
                        
                        // Spacer to push the button down slightly
                        Spacer(minLength: 40)
                    }
                    .padding(.top, 50)
                }
                
                // MARK: Navigation Button
                Button {
                    withAnimation(.easeInOut) {
                        currentPage = nextPageIndex
                    }
                } label: {
                    Text("CONTINUE")
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .frame(maxWidth: 300)
                        .padding(.vertical, 16)
                        .background(isFormValid ? Color.logiSwiftPrimary : Color.gray)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .disabled(!isFormValid)
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }
    }
}

// MARK: - CustomTextField
struct CustomTextField: View {
    var placeholder: String
    @Binding var text: String
    var isMultiline: Bool = false
    
    var body: some View {
        Group {
            if isMultiline {
                TextEditor(text: $text)
                    .scrollContentBackground(.hidden)
                    .padding(.horizontal)
                    .padding(.vertical, 10)
                    .background(RoundedRectangle(cornerRadius: 15).fill(Color.gray.opacity(0.2)))
                    .overlay(
                        Text(text.isEmpty ? placeholder : "")
                            .foregroundColor(.textSecondary.opacity(0.7))
                            .padding(.horizontal, 23) // Adjusted padding for alignment
                            .padding(.top, 18)
                            .allowsHitTesting(false),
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
    @State var isComplete = false
    @State var page = 2
    return UserDetailsView(onboardingComplete: $isComplete, currentPage: $page)
}
