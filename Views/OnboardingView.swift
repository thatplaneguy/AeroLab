//
//  OnboardingView.swift
//  AeroLab
//
//  Created by Pranav on 28/09/2025.
//

import SwiftUI

struct OnboardingView: View {
    @State private var currentPage = 0
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    @AppStorage("hasLaunchedBefore") private var hasLaunchedBefore: Bool = false

    let pages: [OnboardingPage]
    let screenWidth: CGFloat
    let screenHeight: CGFloat

    var body: some View {
            ZStack {
                 
                VStack(spacing: screenHeight * 0.03) {
                    
                    // MARK: Title
                    Text(pages[currentPage].title)
                        .font(.system(size: screenHeight * 0.035, weight: .bold))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, screenWidth * 0.08)
                        .padding(.top, screenHeight * 0.08) // more top padding
                        .foregroundColor(.black)
                    
                    // MARK: Mockup Card
                    if let mockup = pages[currentPage].mockupView {
                        VStack(spacing: screenHeight * 0.015) {
                            mockup
                                .frame(maxHeight: screenHeight * 0.35)
                                .padding()
                                .id(currentPage)
                                .transition(.asymmetric(
                                            insertion: .opacity.combined(with: .move(edge: .trailing)),
                                            removal: .opacity.combined(with: .move(edge: .leading))
                                        ))
                            Text(pages[currentPage].description)
                                .font(.system(size: screenHeight * 0.02, weight: .semibold))
                                .multilineTextAlignment(.leading)
                                .foregroundColor(.black)
                                .padding(.horizontal)
                                .id(currentPage)
                                .transition(.asymmetric(
                                            insertion: .opacity.combined(with: .move(edge: .trailing)),
                                            removal: .opacity.combined(with: .move(edge: .leading))
                                        ))
                        }
                        .background(Color.white)
                        .cornerRadius(20)
                        .animation(.easeInOut(duration: 0.45), value: currentPage)
                        .padding(.horizontal, screenWidth * 0.08)
                        
                    } else {
                        // SF Symbol fallback (smaller)
                        Image(systemName: pages[currentPage].imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(height: screenHeight * 0.15)
                            .foregroundColor(.black)
                            .padding()
                        
                        Text(pages[currentPage].description)
                            .font(.system(size: screenHeight * 0.02, weight: .semibold))
                            .multilineTextAlignment(.leading)
                            .foregroundColor(.black)
                            .padding(.horizontal, screenWidth * 0.08)
                            .id(currentPage)
                            .transition(.asymmetric(
                                        insertion: .opacity.combined(with: .move(edge: .trailing)),
                                        removal: .opacity.combined(with: .move(edge: .leading))
                                    ))
                    }
                        

                    
                    Spacer()
                    
                    // MARK: Tip Card above page dots
                    if let tip = pages[currentPage].tip, let icon = pages[currentPage].tipIcon {
                        HStack(spacing: screenWidth * 0.03) {
                            Image(systemName: icon)
                                .resizable()
                                .scaledToFit()
                                .frame(width: screenHeight * 0.025, height: screenHeight * 0.025)
                                .foregroundColor(pages[currentPage].tipIconColor)
                            
                            Text(tip)
                                .font(.system(size: screenHeight * 0.018, weight: .bold))
                                .foregroundColor(.black)
                                .multilineTextAlignment(.leading)
                        }
                        .padding(screenHeight * 0.015)
                        .frame(width: screenWidth * 0.7) // same width as button
                        .background(pages[currentPage].tipBackgroundColor)
                        .cornerRadius(15)
                        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
                    }
                    
                    // MARK: Page Dots
                    HStack(spacing: 8) {
                        ForEach(0..<pages.count, id: \.self) { index in
                            Circle()
                                .fill(index == currentPage ? Color.colorPeach : Color.gray.opacity(0.4))
                                .frame(width: screenHeight * 0.012, height: screenHeight * 0.012)
                        }
                    }
                    
                    // MARK: Next / Get Started Button
                    Button(action: nextPage) {
                        Text(currentPage == pages.count - 1 ? "Begin Your Journey" : "Next")
                            .font(.system(size: screenHeight * 0.022, weight: .heavy))
                            .foregroundColor(.white)
                            .frame(width: screenWidth * 0.7, height: screenHeight * 0.1)
                            .background(Color.blue)
                            .clipShape(Capsule())
                            .shadow(color: Color.colorBlue.opacity(0.6), radius: 10, x: 0, y: 0)
                    }
                    .padding(.bottom, screenHeight * 0.01)
                }
                .frame(width: screenWidth, height: screenHeight)
                .animation(.easeInOut(duration: 0.4), value: currentPage)
            }
        }

    
    // MARK: Handle Next Page or Finish
    private func nextPage() {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
        
        if currentPage < pages.count - 1 {
            currentPage += 1
        } else {
            finishOnboarding()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8)
            {
                BadgeManager.shared.unlockBadge(withTitle: "Completed Onboarding")
            }
        }
    }
    
    private func finishOnboarding() {
        hasLaunchedBefore = true
        let notification = UINotificationFeedbackGenerator()
        notification.notificationOccurred(.success)

        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first else { return }

        // Take a snapshot of the current screen to keep visible during transition
        let snapshot = window.snapshotView(afterScreenUpdates: false)
        window.addSubview(snapshot!)

        let mainVC = HostingController(
            rootView: ContentView()
                .environmentObject(ProgressManager.shared)
                .environmentObject(MyApp.sharedSettings)
                .environmentObject(BadgeManager.shared)
                .preferredColorScheme(MyApp.sharedSettings.isDarkMode ? .dark : .light)
                .overlay(GlobalBannerOverlay())
        )

        mainVC.modalPresentationStyle = .fullScreen
        window.rootViewController = mainVC
        window.makeKeyAndVisible()

        // Start with transparent new view
        mainVC.view.alpha = 0

        // Animate fade in
        UIView.animate(withDuration: 0.45, delay: 0, options: [.curveEaseInOut], animations: {
            mainVC.view.alpha = 1
            snapshot?.alpha = 0
        }, completion: { _ in
            snapshot?.removeFromSuperview()
            //hasLaunchedBefore = true
        })


    }


}

class HostingController<Content: View>: UIHostingController<Content> {
    var isDarkMode: Bool = false {
        didSet {
            setNeedsStatusBarAppearanceUpdate() // tells iOS to refresh status bar icons
        }
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return isDarkMode ? .lightContent : .darkContent
    }
}

#Preview {
    GeometryReader { geo in
        OnboardingView(
            pages: onboardingPages,
            screenWidth: geo.size.width,
            screenHeight: geo.size.height
        )
        .environmentObject(ProgressManager.shared)
        .environmentObject(AppSettings())
    }
}
