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
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    @AppStorage("hasLaunchedBefore") private var hasLaunchedBefore: Bool = false
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding: Bool = false

    var forceOnboarding: Bool = false


    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.white.ignoresSafeArea()

                if !isLaunched {
                    // Splash animation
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
                                .font(.system(size: geo.size.width * 0.1))
                                .fontWeight(.heavy)
                                .multilineTextAlignment(.center)
                                .foregroundColor(.colorGunMetalHeadline)
                        }
                        Spacer()

                        ZStack(alignment: .leading) {
                            Capsule()
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 8)
                                .shadow(color: Color.black.opacity(0.1), radius: 3, x: 0, y: 2)

                            Capsule()
                                .fill(LinearGradient(gradient: Gradient(colors: [.colorSage.opacity(0.9), .colorBlue.opacity(0.5)]), startPoint: .leading, endPoint: .trailing))
                                .frame(width: (geo.size.width - 80) * progress, height: 8)
                                .animation(.easeInOut(duration: 1.6), value: progress)
                        }
                        .padding(.horizontal, 40)
                        .padding(.bottom, geo.size.height * 0.15)
                    }
                    .onAppear {
                        withAnimation(.easeInOut(duration: 1.6)) { progress = 1.0 }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3.6) {
                            withAnimation(.easeInOut(duration: 0.5)) { isLaunched = true }
                        }
                    }
                } else {
                    // After splash, decide where to go
                    if hasLaunchedBefore &&  !forceOnboarding {
                        ContentView()
                            .transition(.opacity)
                            .preferredColorScheme(MyApp.sharedSettings.isDarkMode ? .dark : .light)
                            .environmentObject(MyApp.sharedSettings)
                    } else {
                        OnboardingView(pages: onboardingPages)
                            .transition(.opacity)
                            .preferredColorScheme(.light)
                            .onAppear {
                                hasLaunchedBefore = true
                            }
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
