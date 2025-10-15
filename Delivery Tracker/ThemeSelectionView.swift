//
//  ThemeSelectionView.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 15/10/2025.
//


import SwiftUI

struct ThemeSelectionView: View {
    @AppStorage("appTheme") var appTheme: String = "system" // "light", "dark", "system"
    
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
                
                Text("Choose Theme")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(.textPrimary)
                    .padding(.bottom, 20)
                
                VStack(spacing: 20) {
                    // Day Mode Button
                    Button {
                        appTheme = "light"
                    } label: {
                        HStack {
                            Text("DAY MODE")
                                .font(.headline)
                                .foregroundColor(appTheme == "light" ? .textPrimary : .textSecondary)
                            Spacer()
                            Image(systemName: "sun.max.fill")
                                .font(.title2)
                                .foregroundColor(appTheme == "light" ? .textPrimary : .textSecondary)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(appTheme == "light" ? Color.logiSwiftAccent.opacity(0.2) : Color.gray.opacity(0.2))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 15)
                                        .stroke(appTheme == "light" ? Color.logiSwiftAccent : Color.clear, lineWidth: 2)
                                )
                        )
                    }
                    .buttonStyle(PlainButtonStyle()) // To prevent default button styling
                    
                    // Night Mode Button
                    Button {
                        appTheme = "dark"
                    } label: {
                        HStack {
                            Image(systemName: "moon.fill")
                                .font(.title2)
                                .foregroundColor(appTheme == "dark" ? .backgroundPrimary : .textPrimary)
                            Text("NIGHT MODE")
                                .font(.headline)
                                .foregroundColor(appTheme == "dark" ? .backgroundPrimary : .textPrimary)
                            Spacer()
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(appTheme == "dark" ? Color.logiSwiftPrimary : Color.gray.opacity(0.2))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 15)
                                        .stroke(appTheme == "dark" ? Color.logiSwiftAccent : Color.clear, lineWidth: 2)
                                )
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                .padding(.horizontal, 20)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.white.opacity(0.8))
                        .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 5)
                )
                .padding(.horizontal)
                
                Text("You can change this later in Settings")
                    .font(.footnote)
                    .foregroundColor(.textSecondary)
                
                Spacer()
            }
            .padding(.top, 50) // Adjust to move content down
        }
    }
}

#Preview {
    ThemeSelectionView()
}