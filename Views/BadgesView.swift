//
//  BadgesView.swift
//  AeroLab
//
//  Created by Pranav on 18/11/2025.
//

import SwiftUI

struct Badge: Identifiable {
    let id = UUID()
    let title: String
    let systemImage: String
    var unlocked: Bool = false
}


struct BadgesView: View {
    private var iconColor: Color { Color.colorGunMetal }
    @ObservedObject private var manager = BadgeManager.shared
    
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 22) {
                ForEach(manager.badges) { badge in
                    let opacity = badge.unlocked ? 1.0 : 0.32
                    VStack(spacing: 8) {
                        Image(systemName: badge.systemImage)
                            .font(.system(size: 30))
                            .foregroundColor(badge.unlocked ? Color.yellow : Color.white)
                            .frame(width: 60, height: 60)
                            .background(badge.unlocked ? Circle().fill(Color.colorYellow.opacity(0.2)) : Circle().fill(Color.gray.opacity(0.2)))
                            .background()
                            .contentShape(Rectangle())

                        Text(badge.title)
                            .font(.caption)
                            .foregroundColor(iconColor.opacity(opacity))
                            .multilineTextAlignment(.center)
                            .frame(height: 30) 
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .padding()
        }
    }
}


                     
               
#Preview {
    BadgesView()
}
