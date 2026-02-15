//
//  BannerView.swift
//  AeroLab
//
//  Created by Pranav on 23/11/2025.
//

import SwiftUI

struct BannerView: View {
    let badge: AchievementBanner
    let onDismiss: () -> Void   // add this
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: badge.systemImage)
                .font(.title2)
            
            VStack(alignment: .leading, spacing: 2) {
                Text("Achievement Unlocked")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                Text(badge.badgeTitle)
                    .font(.headline)
            }
            
            Spacer()
        }
        .padding(14)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
        .shadow(radius: 10, y: 8)
        .padding(.horizontal)
        .onTapGesture {
            onDismiss()
        }
    }
}
