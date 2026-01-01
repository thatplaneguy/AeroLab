//
//  AxesView.swift
//  AeroLab
//
//  Created by Pranav on 02/11/2025.
//

import SwiftUI

struct PrimaryControlView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Control Systems",
            totalScreens: 5,
            currentScreenIndex: 2,
            title: "Three Axes of Flight",
            showCard: false,
            onContinue: {
                path.append("AxesMaths")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            PrimaryControlCard(cardHeight: UIScreen.main.bounds.height * 0.55)
            
            Text("Click the individual arrows to learn more.")
                .bold()
                .font(.footnote)
        }
    }
}

#Preview {
    NavigationStack {
        PrimaryControlView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
