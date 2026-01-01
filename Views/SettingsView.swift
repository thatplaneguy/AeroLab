//
//  SettingsView.swift
//  AeroLab
//
//  Created by Pranav on 29/09/2025.
//

import SwiftUI

struct SettingsView: View
{
    let generator = UIImpactFeedbackGenerator(style: .light)
    @EnvironmentObject var settings: AppSettings
    
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"
    @AppStorage("hasLaunchedBefore") private var hasLaunchedBefore: Bool = true
    @AppStorage("forceOnboarding") private var forceOnboarding: Bool = false
    @AppStorage("userName") private var userName: String = "User"
    
    @State private var showNameSheet = false
    @State private var showLessonThemeSheet = false
    @State private var showThemeSheet = false
    @State private var bounce = false
    @State private var showResetAlert = false
    
    var body: some View
    {
        ZStack {
            (settings.isDarkMode ? Color.black : Color.white)
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.3), value: settings.isDarkMode)
            
            VStack(spacing: 0)
            {
                ScrollView {
                    VStack(spacing: 12) {
                        Text("Settings")
                            .font(.title)
                            .fontWeight(.semibold)
                            .padding(.top, 10)
                            .foregroundStyle(Color.colorGunMetal)
                        
                        SettingsRow(title: "Username", buttonLabel: userName) {
                            showNameSheet = true
                        }
                        .sheet(isPresented: $showNameSheet) {
                            NameEntrySheet(userName: $userName)
                                .presentationDetents([.fraction(0.7)])
                                .onDisappear {
                                    BadgeManager.shared.unlockBadge(withTitle: "Personalise AeroLab")
                                }
                        }
                        
                        SettingsRow(title: "Lesson Theme", buttonLabel: lessonThemeColor.capitalized) {
                            
                            withAnimation(.easeInOut(duration: 0.25)) { showLessonThemeSheet = true }
                            BadgeManager.shared.unlockBadge(withTitle: "Changed App Theme")
                        }
                        .sheet(isPresented: $showLessonThemeSheet) {
                            LessonThemeView(isPresented: $showLessonThemeSheet)
                                .presentationDetents([.fraction(0.18)])
                                .presentationDragIndicator(.visible)
                                .toolbarColorScheme(.dark, for: .tabBar)
                                .padding(.top, 3)
                        }
                        
                        SettingsRow(title: "View Onboarding", buttonLabel: "View") {
                            forceOnboarding = true
                            
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                reloadLaunchView(preserveSettings: true)
                            }
                        }
                        
                        SettingsRow(title: "Dark Mode", buttonLabel: settings.isDarkMode ? "Disable" : "Enable") {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                settings.isDarkMode.toggle()
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5)
                                {
                                    updateTabBarAppearance(for: settings.isDarkMode)
                                }
                                
                            }
                            
                            BadgeManager.shared.unlockBadge(withTitle: "Used Dark Mode")
                        }
                        .simultaneousGesture(TapGesture().onEnded {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3)
                            {
                                updateTabBarAppearance(for: settings.isDarkMode)
                            }
                        })
                        .onSubmit {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3)
                            {
                                updateTabBarAppearance(for: settings.isDarkMode)
                            }
                        }
                        
                        HStack {
                            Text("Danger Zone")
                                .foregroundStyle(Color.red)
                                .fontWeight(.heavy)
                                .bold()
                                .padding()
                                .padding(.top, 20)
                            Spacer()
                        }
                        
                        SettingsRow(title: "Reset Data", buttonLabel: "Reset") {
                            showResetAlert = true
                        }
                        .alert("Are you sure?", isPresented: $showResetAlert) {
                            Button("Reset", role: .destructive) {
                                generator.impactOccurred()
                                
                                ProgressManager.shared.resetAllProgress()
                                BadgeManager.shared.resetAllBadges()
                                BadgeManager.shared = BadgeManager()
                                
                                settings.isDarkMode = false
                                lessonThemeColor = "default"
                                userName = "User"
                                
                                forceOnboarding = true
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                    reloadLaunchView(preserveSettings: true)
                                }
                            }
                            Button("Cancel", role: .cancel) { generator.impactOccurred() }
                        } message: { Text("This will erase all your progress, settings, and achievements.") }
                        
                        Spacer(minLength: 80)
                    }
                    .padding()
                }
                
                
                HStack(spacing: 4) {
                    
                    Text("Swipe right to close")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.leading, 5)
                    
                    Image(systemName: "chevron.right")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.secondary)
                        .offset(x: bounce ? 4 : 0)
                        .animation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true), value: bounce)
                }
                .onAppear { bounce = true }
                .padding(.bottom, 10)
            }
        }
        .toolbarColorScheme(settings.isDarkMode ? .dark : .light, for: .tabBar)
        
    }
    
    private func reloadLaunchView(preserveSettings: Bool) {
        hasLaunchedBefore = false
        
        if let window = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first?.windows.first
        {
            let launch = UIHostingController(
                rootView: LaunchView(forceOnboarding: true)
                    .overlay(GlobalBannerOverlay())
                    .environmentObject(MyApp.sharedSettings)
                    .environmentObject(BadgeManager.shared)
                    .preferredColorScheme(MyApp.sharedSettings.isDarkMode ? .dark : .light)
                    .environmentObject(ProgressManager.shared)
                
                
            )
            
            // Animate the transition
            UIView.transition(with: window,
                              duration: 0.5,
                              options: [.transitionCrossDissolve],
                              animations: {
                window.rootViewController = launch
            }, completion: nil)
        }
        
    }
    
    private func updateTabBarAppearance(for darkMode: Bool) {
        let appearance = UITabBarAppearance()
        appearance.configureWithDefaultBackground()
        appearance.backgroundColor = darkMode ? .black : .white
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
        
        
        // Force tab bar to redraw
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            windowScene.windows.first?.rootViewController?.tabBarController?.tabBar.setNeedsLayout()
            windowScene.windows.first?.rootViewController?.tabBarController?.tabBar.layoutIfNeeded()
        }
    }
    
    
    
}


#Preview {
    SettingsView()
        .environmentObject(ProgressManager.shared)
        .environmentObject(AppSettings())
}
