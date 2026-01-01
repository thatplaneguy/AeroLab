//
//  LessonThemeView.swift
//  AeroLab
//
//  Created by Pranav on 16/11/2025.
//

import SwiftUI

struct LessonThemeView: View {
    @Binding var isPresented: Bool
    @AppStorage("lessonThemeColor") private var themeColor: String = "default"
    let generator = UIImpactFeedbackGenerator(style: .medium)
    
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 25) {
                ForEach(Array(ThemeManager.themes.keys), id: \.self) { name in
                    let palette = ThemeManager.themes[name]!
                    
                    let accent = colorScheme == .dark ? palette.accentDark : palette.accentLight
                    let card = colorScheme == .dark ? palette.cardDark : palette.cardLight
                    let text = colorScheme == .dark ? palette.textDark : palette.textLight
                    
                    VStack(spacing: 8) {
                        ZStack {
                            // rounded card background
                            RoundedRectangle(cornerRadius: 15)
                                .fill(card)
                                .frame(width: 55, height: 55)
                                .shadow(color: Color.black.opacity(0.2), radius: 2, x: 0, y: 2)
                                .animation(.easeInOut(duration: 0.3), value: card)
                            
                            // accent circle
                            Circle()
                                .fill(accent)
                                .frame(width: 35, height: 35)
                                .overlay(
                                    Circle()
                                        .stroke(
                                            themeColor == name
                                            ? Color.accentColor.opacity(0.8)
                                            : Color.clear,
                                            lineWidth: 3
                                        )
                                        .animation(.easeInOut(duration: 0.3), value: themeColor)
                                )
                        }
                        
                        // theme name
                        Text(name.capitalized)
                            .font(.caption)
                            .foregroundColor(text)
                            .lineLimit(1)
                    }
                    .onTapGesture {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                            themeColor = name
                            generator.impactOccurred()
                            isPresented = false
                        }
                    }
                }
            }
            .padding()
        }
    }
}

#Preview {
    LessonThemeView(isPresented: .constant(true))
}
