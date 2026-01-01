//
//  LessonOneCreditsView.swift
//  AeroLab
//
//  Created by Pranav on 01/11/2025.
//

import SwiftUI

struct LessonOneCreditsView: View {

    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 1: Basic Flight Principles",
            totalScreens: 5,
            currentScreenIndex: 5,
            title: "Credits",
            showCard: true,
            onContinue: { path = NavigationPath() },
            onPrevious: { path.removeLast() }
        ) {
            Text("This source of this lesson was compiled both from my own knowledge and information gathered from NASA's Glenn Research Center. It aimed to focus on the basic forces acting on an aircraft in the different stages of flight, and how lift works through a collection of simplified models.")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(Color.colorGunMetal)
                .multilineTextAlignment(.leading)
                .lineSpacing(5)
                .padding(.horizontal, 20)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview {
    NavigationStack {
        LessonOneCreditsView(path: .constant(NavigationPath()))
            .environmentObject(ProgressManager.shared)
    }
}
