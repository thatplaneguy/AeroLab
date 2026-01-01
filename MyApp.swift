//
//  MyApp.swift
//  AeroLab
//
//  Created by Pranav on 28/09/2025.
//

import SwiftUI

@main
struct MyApp: App
{
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    @AppStorage("hasLaunchedBefore") private var hasLaunchedBefore: Bool = false
    static let sharedSettings = AppSettings()
    @StateObject private var settings = sharedSettings
    @StateObject private var progressManager = ProgressManager.shared
    
    init()
    {
        let appearance = UITabBarAppearance()
        appearance.configureWithDefaultBackground() 
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some Scene {
        WindowGroup {
            ZStack {
                LaunchView()
                    .edgesIgnoringSafeArea(.all)
                    .environmentObject(settings)
                    .environmentObject(progressManager)
                    .preferredColorScheme(settings.isDarkMode ? .dark : .light)
                
                // Global banner overlay sits on top
                GlobalBannerOverlay()
            }
        }
    }

}


struct GlobalBannerOverlay: View {
    @ObservedObject var manager = BadgeManager.shared

    var body: some View {
        VStack {
            if let banner = manager.activeBanner, manager.showBanner {
                BannerView(
                    badge: banner,
                    onDismiss: {
                        manager.dismissBanner()
                    }
                )
                .transition(.move(edge: .top).combined(with: .opacity))
                .zIndex(999)
            }

            Spacer()
        }
        .animation(.spring(response: 0.32, dampingFraction: 0.78), value: manager.showBanner)
    }
}






class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        return .portrait
    }
}
