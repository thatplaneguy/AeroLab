//
//  LinearModel.swift
//  AeroLab
//
//  Created by Pranav on 12/01/2026.
//

import SwiftUI

struct LinearModel: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Forming Conclusions",
            totalScreens: 6,
            currentScreenIndex: 2,
            title: "Linear Models",
            showCard: true,
            onContinue: {
                path.append("QuadraticModel")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            Text("""
                Linear Models are rarely used in real scenarios. Whilst they are useful to approximate a relationship across a small space of time, this relationship rarely exists when the time scale increases.
                
                Linear Models are written in the form y = mx+c. Common engineering examples of linear models include small angle approximations, initial relationships between variables, and systems in which one variable directly affects another. They are simple, easy to interpret, but must always be justified by both the range of the data collected, and the purpose of the analysis.
                """)
            .font(.system(size: 16, weight: .medium))
            .foregroundStyle(Color.colorGunMetal)
            .multilineTextAlignment(.leading)
            .lineSpacing(5)
            .padding(.vertical, 5)
        }
    }
}

#Preview {
    NavigationStack {
        LinearModel(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
