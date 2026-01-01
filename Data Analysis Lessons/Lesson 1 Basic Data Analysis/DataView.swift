//
//  DataView.swift
//  AeroLab
//
//  Created by Pranav on 22/12/2025.
//

import SwiftUI

struct DataView: View {
    @ObservedObject var project: Project
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: project.title,
            totalScreens: 8,
            currentScreenIndex: 1,
            title: "Introduction to Data Analysis",
            showCard: true,
            onContinue: {
                path.append("DiscreteContinuousView")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            Text("""
                So far, we've learnt about the characteristics and design of flight. But, how do we actually test these? In this series of lessons, we will learn what data actually is and how you represent it.
                
                In engineering, data isn't just numbers - it shows how a system behaves under different conditions. Data can be collected as:
                - Time-varying (values that change with time, such as altitude or speed)
                - Repeated Measurements (data collected across multiple flights)
                - Imperfect Readings (readings affected by unwanted noise and uncertainty)
                
                Sole measurements are rarely meaningful on their own. Engineers often look at data holistically as a full collection rather than a set of numbers, finding patterns across observations, and so performance is described using distributions rather than isolated values.
                
                The goal of data analysis is not to find 'correct' numbers, but to take away reliable patterns that are present despite uncertainty.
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
        DataView(
            project: Project(title: "Lesson 1: Basic Data Analysis", category: "Data Analysis"),
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
