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
            totalScreens: 5,
            currentScreenIndex: 2,
            title: "Linear Models",
            showCard: true,
            onContinue: {
                path.append("LessonTwoQuizView")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            Text("""
                Linear Models are rarely used in real scenarios. Whilst they are useful to approximate a relationship across a small space of time, this relationship rarely exists when the time scale increases.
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
