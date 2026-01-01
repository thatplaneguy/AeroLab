//
//  ForcesDiagramView.swift
//  AeroLab
//
//  Created by Pranav on 20/10/2025.
//

import SwiftUI

struct ForcesDiagramView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 1: Basic Flight Principles",
            totalScreens: 5,
            currentScreenIndex: 2,
            title: "Forces During Landing",
            showCard: false,
            onContinue: { path.append("FlapsView") },
            onPrevious: { path.removeLast() },
        ) {
            ForcesDiagramCard(cardHeight: UIScreen.main.bounds.height * 0.55)
                .padding(.vertical)
            
            Text("Click the individual arrows to learn more.")
                .bold()
                .font(.footnote)
        }
    }
}

#Preview {
    NavigationStack {
        ForcesDiagramView(path: .constant(NavigationPath()))
            .environmentObject(ProgressManager.shared)
    }
}
