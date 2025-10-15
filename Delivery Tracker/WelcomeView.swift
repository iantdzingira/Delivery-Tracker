//
//  ContentView.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 13/10/2025.
//
import SwiftUI

struct WelcomeView: View {
    @State private var currentPage = 0
    @State private var iconScale: CGFloat = 0.8
    @State private var iconOpacity: Double = 0
    @State private var textOpacity: Double = 0
    
    var body: some View {
        ZStack {
            Color.backgroundPrimary.ignoresSafeArea()
            
            LinearGradient(
                colors: [.logiSwiftPrimary.opacity(0.03), .logiSwiftAccent.opacity(0.03)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                ZStack {
                    Circle()
                        .fill(Color.secondary.opacity(0.1))
                        .frame(width: 180, height: 180)
                        .blur(radius: 10)
                    
                    Image("LogiSwift")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 300, height: 300)
                        .clipShape(RoundedRectangle(cornerRadius: 24))
                        .shadow(color: .logiSwiftPrimary.opacity(0.3), radius: 15, x: 0, y: 5)
                        .scaleEffect(iconScale)
                        .opacity(iconOpacity)
                }
                
                VStack(spacing: 16) {
                    Text("LOGISWIFT")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(.textPrimary)
                        .tracking(1.5)
                    
                    Text("Smart Logistics. Swift Deliveries.")
                        .font(.system(size: 16, weight: .medium, design: .default))
                        .foregroundColor(.textSecondary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                        .opacity(0.8)
                }
                .opacity(textOpacity)
                
                Spacer()
                
                HStack(spacing: 12) {
                    ForEach(0..<4, id: \.self) { index in
                        Capsule()
                            .fill(index == currentPage ? Color.logiSwiftAccent : Color.textSecondary.opacity(0.4))
                            .frame(width: index == currentPage ? 24 : 8, height: 8)
                    }
                }
                .animation(.easeInOut(duration: 0.3), value: currentPage)
                .padding(.bottom, 50)
            }
            .padding(.horizontal, 40)
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                iconScale = 1.0
                iconOpacity = 1.0
            }
            
            withAnimation(.easeOut(duration: 0.8).delay(0.2)) {
                textOpacity = 1.0
            }
        }
    }
}

#Preview {
    WelcomeView()
}

