//
//  ReflectionView.swift
//  AeroLab
//
//  Created by Pranav on 01/01/2026.
//


//
//  ReflectionView.swift
//  AeroLab
//
//  Created by Pranav on 01/01/2026.
//

import SwiftUI

struct ReflectionView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Paper Plane Experiment",
            totalScreens: 5,
            currentScreenIndex: 5,
            title: "Reflection",
            showCard: true,
            onContinue: {
                path = NavigationPath()
            },
            onPrevious: {
                path.removeLast()
            },

        ) {
            Text("""
                Congratulations! You have completed the experiment. 

                Take a moment to reflect on what you learned from planning, carrying out, and analyzing your very own paper plane experiment.

                Ask yourself:
                - Did your hypothesis match the results?
                - What trends did you observe between the independent and dependent variables?
                - Were there any surprises or anomalies in your data?
                - How could you improve the experiment next time?

                You can now view your data visually in the Graph section and explore your flights in the AR Flight Lab. Think about how these insights might apply to real-world aeronautical scenarios.

                Reflection is just as important as the experiment itself.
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
        ReflectionView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
