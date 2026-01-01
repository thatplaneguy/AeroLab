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
        switch lessonName {
        case "Lesson 1: Basic Flight Principles":
            FlightView(project: project, path: $path)
            
        case "Lesson 2: Control Systems":
            AxesView(project: project, path: $path)
            
        case "Lesson 1: Basic Data Analysis":
            DataView(project: project, path: $path)
            
        case "AR Flight Lab":
            IntroView(project: project, path: $path)
                .onAppear {
                    BadgeManager.shared.unlockBadge(withTitle: "Started First Experiment")
                }
            
        default:
            Text("Lesson not found")
        }
    }
}

struct NavigationRouter: View {
    @Binding var path: NavigationPath
    let destination: String
    
    var body: some View {
        switch destination {
        case "ForcesDiagram":
            ForcesDiagramView(path: $path)
        case "FlapsView":
            FlapsView(path: $path)
        case "LessonOneQuizView":
            LessonOneQuizView(path: $path)
        case "LessonOneCreditsView":
            LessonOneCreditsView(path: $path)
            
        case "PrimaryControlView":
            PrimaryControlView(path: $path)
        case "AxesMaths":
            AxesMaths(path: $path)
        case "DihedralEffect":
            DihedralEffect(path: $path)
        case "LessonTwoQuizView":
            LessonTwoQuizView(path: $path)
        case "LessonTwoCreditsView":
            LessonTwoCreditsView(path: $path)
            
        case "DiscreteContinuousView":
            DiscreteContinuousView(path: $path)
        case "NoiseView":
            NoiseView(path: $path)
        case "DataSpreadView":
            DataSpreadView(path: $path)
        case "DistributionView":
            DistributionView(path: $path)
        case "JudgementView":
            JudgementView(path: $path)
        case "DataAnalysisQuiz1":
            DataAnalysisQuiz1(path: $path)
        case "DataAnalysisCredits1":
            DataAnalysisCredits1(path: $path)
            
        case "UsageView":
            UsageView(path: $path)
        case "DataSourceView":
            DataSourceView(path: $path)
        case "CustomiseView":
            if ProgressManager.shared.currentExperimentData != nil {
                CustomiseView(
                    path: $path
                ) { data, customization in
                    // Save the customization to ProgressManager
                    ProgressManager.shared.generatedGraphSettings[data.id] = customization
                }
                .environmentObject(ProgressManager.shared)
            } else {
                Text("No experiment selected")
            }
            
        case "ChartView":
            if let experiment = ProgressManager.shared.currentExperimentData {
                let customization = ProgressManager.shared.generatedGraphSettings[experiment.id] ?? GraphCustomizationModel()
                ChartView(experimentData: experiment, customization: customization)
                    .environmentObject(ProgressManager.shared)
            } else {
                Text("No experiment selected")
            }
            
        case "ARViewer":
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

        case "AnalysisView":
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

        case "ExperimentEndView":
            ExperimentEndView(path: $path)
            
        default:
            Text("Unknown view: \(destination)")
        }
    }
    
}
