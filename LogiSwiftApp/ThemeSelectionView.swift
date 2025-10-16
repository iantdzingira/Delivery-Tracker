//
//  ThemeSelectionView.swift
//  Delivery Tracker
//
//  Created by Ian. T. Dzingira on 15/10/2025.
//
import SwiftUI

struct ThemeSelectionView: View {
    @State private var selectedTheme: AppTheme = .light
    @Environment(\.colorScheme) private var systemColorScheme
    
    enum AppTheme: String, CaseIterable {
        case light = " "
        case dark = ""
        
        var colorScheme: ColorScheme? {
            switch self {
            case .light: return .light
            case .dark: return .dark
            }
        }
        
        var backgroundColor: Color {
            switch self {
            case .light: return Color.white
            case .dark: return Color(red: 0.1, green: 0.1, blue: 0.15)
            }
        }
        
        var cardBackground: Color {
            switch self {
            case .light: return Color(red: 0.97, green: 0.97, blue: 0.98)
            case .dark: return Color(red: 0.15, green: 0.15, blue: 0.2)
            }
        }
        
        var textColor: Color {
            switch self {
            case .light: return Color(red: 0.1, green: 0.1, blue: 0.15)
            case .dark: return Color.white
            }
        }
        
        var accentColor: Color {
            switch self {
            case .light: return Color(red: 0.0, green: 0.4, blue: 0.8)
            case .dark: return Color(red: 0.0, green: 0.7, blue: 1.0)
            }
        }
        
        var previewImage: String {
            switch self {
            case .light: return "sun.max.fill"
            case .dark: return "moon.fill"
            }
        }
    }
    
    var body: some View {
        ZStack {

            selectedTheme.backgroundColor
                .ignoresSafeArea()
            
            VStack(spacing: 32) {
                Spacer(minLength: 200)
                VStack(spacing: 12) {
                    Text("Choose Theme")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundColor(selectedTheme.textColor)
                    
                    Text("Select your preferred appearance")
                        .font(.system(size: 16, weight: .regular, design: .default))
                        .foregroundColor(selectedTheme.textColor.opacity(0.7))
                }
                .padding(.top, 20)
                
                VStack(spacing: 20) {
                    ForEach(AppTheme.allCases, id: \.self) { theme in
                        ThemeCard(
                            theme: theme,
                            isSelected: selectedTheme == theme,
                            onSelect: { selectedTheme = theme }
                        )
                        .environment(\.colorScheme, theme.colorScheme ?? systemColorScheme)
                    }
                }
                .padding(.horizontal, 24)
                
                Spacer(minLength: 200)
                Text("You can change this later in Settings")
                    .font(.system(size: 14, weight: .medium, design: .default))
                    .foregroundColor(selectedTheme.textColor.opacity(0.6))
                    .padding(.bottom, 30)
                
                Spacer(minLength: 180)
            }
        }
        .preferredColorScheme(selectedTheme.colorScheme)
    }
  
}

struct ThemeCard: View {
    let theme: ThemeSelectionView.AppTheme
    let isSelected: Bool
    let onSelect: () -> Void
    
    @Environment(\.colorScheme) private var colorScheme
    
    var body: some View {
        Button(action: onSelect) {
            VStack(spacing: 16) {
                Spacer(minLength: 30)
                
                ZStack {
                    RoundedRectangle(cornerRadius: 300)
                        .fill(theme.cardBackground)
                        .frame(width: 200 ,height: 80)
                        .overlay(
                            RoundedRectangle(cornerRadius: 300)
                                .stroke(isSelected ? theme.accentColor : Color.clear, lineWidth: 3)
                        )
                    
                    VStack(spacing: 8) {
                        HStack{
                            Text("\(theme.rawValue)")
                                
                            
                            Image(systemName: theme.previewImage)
                                .font(.system(size: 28))
                                .foregroundColor(theme.accentColor)
                            
                        }
                    }
                    
                    HStack {
                        Text(theme.rawValue)
                            .font(.system(size: 18, weight: .semibold, design: .default))
                            .foregroundColor(theme.textColor)
                        
                        Spacer()
                        
                    }
                    .padding(.horizontal, 4)
                }
            }
        }
    }
}

struct ThemeSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        ThemeSelectionView()
    }
}
