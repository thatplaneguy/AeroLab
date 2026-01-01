//
//  IntroView.swift
//  AeroLab
//
//  Created by Pranav on 01/01/2026.
//


//
//  IntroView.swift
//  AeroLab
//
//  Created by Pranav on 25/12/2025.
//

import SwiftUI

struct IntroView: View {
    @ObservedObject var project: Project
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: project.title,
            totalScreens: 7,
            currentScreenIndex: 1,
            title: "Introduction to Flight Lab",
            showCard: true,
            onContinue: {
                path.append("UsageView")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            Text("""
                Flight lab is a tool aimed at making data easy to visualise in the comfort of your own space. Users explore experimental data, uncertainty, and model choice spatially, mirroring how engineers interpret flight test results. They can select between using their own data gathered from their own experiment, or choosing to allow the app to generate its own set of data.
                
                Note that it is *highly recommended* to complete the folllowing lessons before proceeding:
                - Aerodynamics Lesson 1 
                - Data Analysis Lesson 1 & 2 
                - Paper Plane Experiment
                
                Input or generate your own flight data, and explore trajectories, patterns, and learn how to analyse data in different scenarios.
                
                It is up to you how to interpret the data.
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
        IntroView(
            project: Project(title: "AR Flight Lab", category: "Experiment"),
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
