//
//  OnboardingPage.swift
//  AeroLab
//
//  Created by Pranav on 28/09/2025.
//

import SwiftUI

struct OnboardingPage: Identifiable
{
    let id = UUID()
    let imageName: String
    let title: String
    let description: String
    let tip: String?
    let tipIcon: String?
    let tipBackgroundColor: Color
    let tipIconColor: Color
    let mockupView: AnyView?
}
