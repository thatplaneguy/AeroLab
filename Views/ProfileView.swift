//
//  ProfileView.swift
//  AeroLab
//
//  Created by Pranav on 03/10/2025.
//

import SwiftUI

struct ProfileView: View
{
    @AppStorage("userName") private var userName: String = "User"
    @EnvironmentObject var settings: AppSettings
    @State private var navigateToSettings = false

    var body: some View
    {
        NavigationStack
        {
            GeometryReader
            { geo in
                VStack
                {
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .foregroundStyle(.gray)
                        .padding(.top, 40)

                    Text(userName)
                        .font(.title)
                        .fontWeight(.bold)
                        .padding(.top, 8)
                        .foregroundStyle(Color.colorGunMetal)

                    Spacer()
                    
                    VStack
                    {
                        BadgesView()
                    
                        Spacer()
                        
                        SettingsRow(title: "Settings", buttonLabel: "Advanced")
                        {
                            let generator = UIImpactFeedbackGenerator(style: .light)
                            generator.impactOccurred()

                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1)
                            {
                                withAnimation(.spring(response: 0.3, dampingFraction: 0.6))
                                {
                                    navigateToSettings = true
                                }
                            }
                        }
                    }
                    .padding(.bottom, 20)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .navigationBarTitleDisplayMode(.inline)

                .navigationDestination(isPresented: $navigateToSettings)
                {
                    SettingsView()
                        .environmentObject(settings)
                        .preferredColorScheme(settings.isDarkMode ? .dark : .light)
                }
            }
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(AppSettings())
}
