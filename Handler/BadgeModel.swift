//
//  BadgeModel.swift
//  AeroLab
//
//  Created by Pranav on 23/11/2025.
//


import SwiftUI
import Combine

// Reactive badge
class BadgeModel: ObservableObject, Identifiable {
    let id = UUID()
    let title: String
    let systemImage: String
    @Published var unlocked: Bool
    
    init(title: String, systemImage: String, unlocked: Bool = false) {
        self.title = title
        self.systemImage = systemImage
        self.unlocked = unlocked
    }
}
