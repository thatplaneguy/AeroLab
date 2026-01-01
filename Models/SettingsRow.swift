//
//  SettingsRow.swift
//  AeroLab
//
//  Created by Pranav on 03/10/2025.
//

import SwiftUI

struct SettingsRow: View {
    let title: String
    let buttonLabel: String
    let action: () -> Void

    @State private var pressed = false
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"
    @Environment(\.colorScheme) private var colorScheme
    
    let generator = UIImpactFeedbackGenerator(style: .medium)
    
    private var currentPalette: ThemePalette {
        ThemeManager.themes[lessonThemeColor] ?? ThemeManager.themes["default"]!
    }

    private var accentColor: Color {
        colorScheme == .dark ? currentPalette.textDark : currentPalette.accentLight
    }

    private var surfaceColor: Color {
        colorScheme == .dark ? currentPalette.surfaceDark : currentPalette.surfaceLight
    }

  
    
    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                pressed = true
            }
            generator.impactOccurred()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                pressed = false
                action()
            }
        }) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.colorGunMetal)
                    
                    Text(buttonLabel)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.gray)
                        .lineLimit(1)
                }
                Spacer()
                
                ZStack {
                    Circle()
                        .fill(surfaceColor.opacity(0.9))
                        .frame(width: 32, height: 32)
                    Image(systemName: "chevron.right")
                        .foregroundColor(accentColor)
                        .font(.system(size: 16, weight: .semibold))
                }
                .scaleEffect(pressed ? 0.85 : 1)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: pressed)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.colorDarkGray.opacity(0.9))
                    .shadow(color: Color.colorBlack.opacity(0.08), radius: 6, x: 0, y: 4)
                    .shadow(color: Color.colorWhite.opacity(0.8), radius: 2, x: 0, y: -1)
            )
        }
        .buttonStyle(PlainButtonStyle())
        .padding(.horizontal, 16)
        .padding(.vertical, 6)
    }
    
}
