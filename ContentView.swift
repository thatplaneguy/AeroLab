//
//  ContentView.swift
//  AeroLab
//
//  Created by Pranav on 28/09/2025.
//

import SwiftUI

struct ContentView: View
{
    @State private var refresh = false
    @State private var isVisible = false
    @EnvironmentObject var settings: AppSettings
    
    var body: some View
    {
        ZStack
        {
            TabView
            {
                HomeView()
                    .tabItem
                {
                    Label("Home", systemImage: "house.fill")
                }
                
                ProjectView()
                    .tabItem
                {
                    Label("Project", systemImage: "book.pages.fill")
                }
                
                ProfileView()
                    .tabItem
                {
                    Label("Profile", systemImage: "person.circle.fill")
                }
            }
            .tint(Color.colorGunMetal)
            .id(refresh)
            .opacity(isVisible ? 1 : 0)
            .environment(\.colorScheme, settings.isDarkMode ? .dark : .light)
            .toolbarColorScheme(settings.isDarkMode ? .dark : .light, for: .tabBar)
            .animation(.easeInOut(duration: 0.35), value: isVisible)
        }
        .onAppear
        {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.01)
            {
                refresh.toggle()
                withAnimation
                {
                    isVisible = true
                }
            }
            

        }
    }
}



