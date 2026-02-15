//
//  LessonContainer.swift
//  AeroLab
//
//  Created by Pranav on 02/11/2025.
//

import SwiftUI

struct LessonContainer<Content: View>: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"

    let projectTitle: String
    let totalScreens: Int
    let currentScreenIndex: Int
    let title: String
    let onContinue: () -> Void
    let onPrevious: (() -> Void)?
    let content: Content
    let showCard: Bool
    let showContinueButton: Bool

    init(
        path: Binding<NavigationPath>,
        projectTitle: String,
        totalScreens: Int,
        currentScreenIndex: Int,
        title: String,
        showCard: Bool = true,
        showContinueButton: Bool = true,
        onContinue: @escaping () -> Void,
        onPrevious: (() -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) {
        self._path = path
        self.projectTitle = projectTitle
        self.totalScreens = totalScreens
        self.currentScreenIndex = currentScreenIndex
        self.title = title
        self.onContinue = onContinue
        self.onPrevious = onPrevious
        self.content = content()
        self.showCard = showCard
        self.showContinueButton = showContinueButton
    }

    let generator = UIImpactFeedbackGenerator(style: .medium)

    var body: some View {
        GeometryReader { geo in
            let palette = ThemeManager.themes[lessonThemeColor]!
            let background = colorScheme == .dark ? palette.backgroundDark : palette.backgroundLight
            let surface = colorScheme == .dark ? palette.surfaceDark : palette.surfaceLight
            let card = colorScheme == .dark ? palette.cardDark : palette.cardLight
            let textColor = colorScheme == .dark ? palette.textDark : palette.textLight

            ZStack {
                background.ignoresSafeArea()

                VStack {
                    HStack {
                        Button(action: {
                            generator.impactOccurred()
                            let fraction = Double(currentScreenIndex) / Double(totalScreens)
                            progressManager.updateProgress(for: projectTitle, to: fraction)
                            withAnimation(.easeInOut) {
                                path.removeLast(path.count)
                            }
                        }) {
                            Label("Exit", systemImage: "xmark.circle.fill")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(Color.red.opacity(0.8))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Capsule().fill(surface).opacity(0.6))
                        }
                        .padding(.leading, 10)
                        .padding(.top, 10)
                        Spacer()
                    }

                    Spacer()

                    Text(title)
                        .font(.system(size: 30, weight: .heavy))
                        .padding(.bottom, 25)
                        .padding(.top, 5)
                        .padding(.horizontal, 20)
                        .foregroundStyle(textColor)

                    if showCard {
                        ZStack {
                            RoundedRectangle(cornerRadius: 25)
                                .foregroundStyle(card)
                                .shadow(color: background.opacity(0.1), radius: 15, x: 0, y: 8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 25)
                                        .stroke(background.opacity(0.15), lineWidth: 1)
                                )

                            ScrollView(showsIndicators: false) {
                                VStack(alignment: .leading, spacing: 16) {
                                    content
                                }
                                .padding(.top, 30)
                                .padding(.bottom, 20)
                                .padding(.horizontal, 15)
                            }
                        }
                        .frame(height: geo.size.height * 0.6)
                        .padding(.horizontal, 20)
                    } else {
                        VStack(alignment: .leading, spacing: 16) {
                            content
                        }
                        .padding(.horizontal, 20)
                    }

                    Spacer()
                    Spacer()

                    HStack {
                        if let onPrevious = onPrevious {
                            Button(action: {
                                generator.impactOccurred()
                                withAnimation(.easeInOut) { onPrevious() }
                            }) {
                                Text("Previous")
                                    .font(.system(size: geo.textSize, weight: .heavy))
                                    .foregroundStyle(textColor)
                                    .bold()
                                    .frame(width: showContinueButton ? geo.buttonWidth * 0.6 : geo.buttonWidth, height: geo.buttonHeight)
                                    .background(surface)
                                    .clipShape(Capsule())
                                    .shadow(color: card.opacity(0.6), radius: 6)
                                    .padding(.trailing, showContinueButton ? 5 : 0)
                            }
                        }

                        if showContinueButton {
                            Button(action: {
                                generator.impactOccurred()

                                let increment = 1.0 / Double(totalScreens)
                                let current = progressManager.lessonProgress[projectTitle] ?? 0
                                let newValue = min(current + increment, 1.0)
                                progressManager.updateProgress(for: projectTitle, to: newValue)

                                let isLastScreen = currentScreenIndex == totalScreens - 1
                                if isLastScreen {
                                    BadgeManager.shared.unlockBadge(withTitle: "Completed First Lesson")
                                }

                                withAnimation(.easeInOut(duration: 0.4)) {
                                    onContinue()
                                }
                            }) {
                                Text("Continue")
                                    .font(.system(size: geo.textSize, weight: .heavy))
                                    .foregroundStyle(textColor)
                                    .bold()
                                    .frame(width: geo.buttonWidth * 0.6, height: geo.buttonHeight)
                                    .background(surface)
                                    .clipShape(Capsule())
                                    .shadow(color: card.opacity(0.6), radius: 6)
                                    .padding(.leading, 5)
                            }
                        }
                    }
                    .padding(.bottom, 10)
                    .padding(.horizontal, 20)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .tabBar)
    }
}
