//
//  ContentView.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 13/10/2025.
//
import SwiftUI

struct WelcomeView: View {
    @Binding var currentPage: Int
    @State private var iconScale: CGFloat = 0.8
    @State private var iconOpacity: Double = 0
    @State private var textOpacity: Double = 0
    
    private let nextPageIndex = 1
    
    var body: some View {
        ZStack {
            Color.backgroundPrimary.ignoresSafeArea()
            
            .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                    Image("LogiSwift")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 300, height: 300)
                    
                    VStack(spacing: 16) {
                        Text("LOGISWIFT")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundColor(.textPrimary)
                            .tracking(1.5)
                        
                        Text("Smart Logistics. Swift Deliveries.")
                            .font(.system(size: 18, weight: .medium, design: .default))
                            .foregroundColor(.textSecondary)
                            .multilineTextAlignment(.center)
                            .lineSpacing(4)
                            .opacity(0.8)
                    }
                    .opacity(textOpacity)
                    
                Spacer()
                    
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
    }

#Preview {
    @Previewable @State var page = 0
    return WelcomeView(currentPage: $page)
}
