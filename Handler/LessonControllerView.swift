//
//  LessonControllerView.swift
//  AeroLab
//
//  Created by Pranav on 18/10/2025.
//

import SwiftUI


struct LessonControllerView: View {
    let lessonName: String
    @ObservedObject var project: Project
    @Binding var path: NavigationPath

    var body: some View {
        lessonView
            .navigationDestination(for: String.self) { value in
                NavigationRouter(path: $path, destination: value)
            }
            .onAppear {
                BadgeManager.shared.unlockBadge(withTitle: "Start First Lesson")
            }
    }

    @ViewBuilder
    private var lessonView: some View {
        if let builder = LessonRegistry.lessons[lessonName] {
            builder(project, $path)
        } else {
            Text("Lesson not found")
        }
    }
}

struct NavigationRouter: View {
    @Binding var path: NavigationPath
    let destination: String

    var body: some View {

        if destination == "CustomiseView" {

            if ProgressManager.shared.currentExperimentData != nil {
                CustomiseView(path: $path) { data, customization in
                    ProgressManager.shared.generatedGraphSettings[data.id] = customization
                }
                .environmentObject(ProgressManager.shared)
            } else {
                Text("No experiment selected")
            }

        } else if destination == "ChartView" {

            if let experiment = ProgressManager.shared.currentExperimentData {
                let customization =
                ProgressManager.shared.generatedGraphSettings[experiment.id]
                ?? GraphCustomizationModel()

                ChartView(experimentData: experiment, customization: customization)
                    .environmentObject(ProgressManager.shared)
            } else {
                Text("No experiment selected")
            }

        } else if destination == "ARViewer" {

            if let experiment = ProgressManager.shared.currentExperimentData {
                let customization =
                ProgressManager.shared.generatedGraphSettings[experiment.id]
                ?? GraphCustomizationModel()

                ARViewer(
                    experimentData: experiment,
                    customization: customization,
                    onContinue: {
                        path.append("AnalysisView")
                    }
                )
            } else {
                Text("No experiment selected")
            }

        } else if destination == "AnalysisView" {

            if let experiment = ProgressManager.shared.currentExperimentData {
                let customization =
                ProgressManager.shared.generatedGraphSettings[experiment.id]
                ?? GraphCustomizationModel()

                AnalysisView(
                    path: $path,
                    experimentData: experiment,
                    customization: customization
                )
            } else {
                Text("No experiment selected")
            }

        } else if let builder = RouteRegistry.routes[destination] {
            
            builder($path)

        } else {
            Text("Unknown view: \(destination)")
        }
    }
}
