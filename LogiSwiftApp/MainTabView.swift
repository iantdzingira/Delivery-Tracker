//
//  MainTabView.swift
//  LogiSwiftApp
//
//  Created by Ian. T. Dzingira on 17/10/2025.
//


import SwiftUI

struct MainTabView: View {
    enum TabSelection: String, CaseIterable {
        case routes = "Routes"
        case stops = "Stops"
    }
    
    @State private var selectedTab: TabSelection = .routes
    
    var indicatorWidth: CGFloat {
        UIScreen.main.bounds.width / 2.5
    }

    var body: some View {
        ZStack {
            Color.backgroundPrimary.ignoresSafeArea()
            
            VStack(spacing: 0) {
                VStack(spacing: 4) {
                    HStack {
                        ForEach(TabSelection.allCases, id: \.self) { tab in
                            Button {
                                withAnimation(.easeOut(duration: 0.2)) {
                                    selectedTab = tab
                                }
                            } label: {
                                Text(tab.rawValue)
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(.textPrimary)
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color.gray.opacity(0.5))
                            .frame(height: 2)
                        
                        Rectangle()
                            .fill(Color.logiSwiftPrimary)
                            .frame(width: indicatorWidth, height: 4)
                            .offset(x: selectedTab == .routes ? 20 : indicatorWidth + 20)
                    }
                }
                .padding(.top, 10)
                
                Group {
                    if selectedTab == .routes {
                        RoutesListView()
                            .transition(.opacity)
                    } else {
                        StopsListView()
                            .transition(.opacity)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }
}

#Preview {
    MainTabView()
}