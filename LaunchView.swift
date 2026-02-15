//
//  LaunchView.swift
//  AeroLab
//
//  Created by Pranav on 02/10/2025.
//

import SwiftUI

struct LaunchView: View {
    @State private var progress: CGFloat = 0
    @State private var isLaunched: Bool = false
    @State private var planeOffset: CGFloat = 0
    @State private var onboardingID = UUID()

    var forceOnboarding: Bool = false

    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    @AppStorage("hasLaunchedBefore") private var hasLaunchedBefore: Bool = false
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"

    @Environment(\.colorScheme) private var colorScheme

    private var currentPalette: ThemePalette { // The current colour theme which the user has chosen
        ThemeManager.themes[lessonThemeColor] ?? ThemeManager.themes["default"]!
    }

    private var surfaceColor: Color {
        currentPalette.surfaceLight
    }

    private var accentGradient: LinearGradient {
        LinearGradient( // gradient for launch progress bar
            colors: [
                surfaceColor.opacity(0.55),
                surfaceColor.opacity(0.95)
            ],
            startPoint: .leading,
            endPoint: .trailing
        )
    }

    var body: some View {
        GeometryReader { geo in
            let safeWidth = geo.size.width //Calculate usable screen area on launch
            let safeHeight = geo.size.height

            ZStack {
                Color.white
                    .ignoresSafeArea(edges: .all)

                if !isLaunched {
                    VStack {
                        Spacer()
                        VStack(spacing: 8) {
                            Image("plane")
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: 100, maxHeight: 100)
                                .offset(y: planeOffset)
                                .onAppear {
                                    planeOffset = 20
                                    withAnimation(.easeInOut(duration: 1.2).delay(0.3)) {
                                        planeOffset = -40
                                    }
                                    withAnimation(.easeInOut(duration: 1).delay(1.5)) {
                                        planeOffset = -20
                                    }
                                }

                            Text("AeroLab")
                                .font(.system(size: safeWidth * 0.1))
                                .fontWeight(.heavy)
                                .multilineTextAlignment(.center)
                                .foregroundColor(.colorGunMetalHeadline)
                        }
                        Spacer()

                        ZStack(alignment: .leading) {
                            // Custom progress bar track
                            Capsule()
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 9)
                                .shadow(
                                    color: Color.black.opacity(0.12),
                                    radius: 6,
                                    y: 2
                                )

                            // Progress Bar foreground
                            Capsule()
                                .fill(accentGradient)
                                .frame(width: (safeWidth - 80) * progress, height: 8)
                                .overlay(
                                    Capsule()
                                        .fill(
                                            LinearGradient(
                                                colors: [
                                                    Color.white.opacity(0.12),
                                                    Color.clear
                                                ],
                                                startPoint: .leading,
                                                endPoint: .center
                                            )
                                        )
                                )
                                .blur(radius: 0.25)

                                .shadow(
                                    color: Color.black.opacity(0.12),
                                    radius: 6,
                                    y: 2
                                )
                                .animation(.interactiveSpring(duration: 2), value: progress)
                        }
                        .padding(.horizontal, 40)
                        .padding(.bottom, safeHeight * 0.15)

                    }
                    .onAppear {
                        withAnimation(.easeInOut(duration: 1.6)) { progress = 1.0 }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3.6) {
                            withAnimation(.easeInOut(duration: 0.5)) { isLaunched = true }
                        }
                    }
                } else {
                    // After splash, decide where to go
                    if hasLaunchedBefore && !forceOnboarding {
                        ContentView()
                            .transition(.opacity)
                            .preferredColorScheme(MyApp.sharedSettings.isDarkMode ? .dark : .light)
                            .environmentObject(MyApp.sharedSettings)
                    } else {
                        // Get safe area from the current window
                        let windowInsets = UIApplication.shared.connectedScenes
                            .compactMap { $0 as? UIWindowScene }
                            .first?.windows.first?.safeAreaInsets

                        let topInset = windowInsets?.top ?? 0
                        let bottomInset = windowInsets?.bottom ?? 0
                        let safeWidth = UIScreen.main.bounds.width
                        let safeHeight = UIScreen.main.bounds.height - topInset - bottomInset

                        OnboardingView(
                            pages: onboardingPages,
                            screenWidth: safeWidth,
                            screenHeight: safeHeight
                        )
                        .transition(.opacity)
                        .preferredColorScheme(.light)
                        .id(onboardingID)

                    }
                }
            }
        }
    }
}

#Preview {
    LaunchView()
        .environmentObject(ProgressManager.shared)
}
