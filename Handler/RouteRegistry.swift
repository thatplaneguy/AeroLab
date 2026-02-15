//
//  RouteRegistry.swift
//  AeroLab
//
//  Created by Pranav on 15/02/2026.
//

import SwiftUI

typealias RouteBuilder = (Binding<NavigationPath>) -> AnyView

@MainActor
struct RouteRegistry {

    static let routes: [String: RouteBuilder] = [

        "ForcesDiagram": { path in AnyView(ForcesDiagramView(path: path)) },
        "FlapsView": { path in AnyView(FlapsView(path: path)) },
        "LessonOneQuizView": { path in AnyView(LessonOneQuizView(path: path)) },
        "LessonOneCreditsView": { path in AnyView(LessonOneCreditsView(path: path)) },

        "PrimaryControlView": { path in AnyView(PrimaryControlView(path: path)) },
        "AxesMaths": { path in AnyView(AxesMaths(path: path)) },
        "DihedralEffect": { path in AnyView(DihedralEffect(path: path)) },
        "LessonTwoQuizView": { path in AnyView(LessonTwoQuizView(path: path)) },
        "LessonTwoCreditsView": { path in AnyView(LessonTwoCreditsView(path: path)) },

        "DiscreteContinuousView": { path in AnyView(DiscreteContinuousView(path: path)) },
        "NoiseView": { path in AnyView(NoiseView(path: path)) },
        "DataSpreadView": { path in AnyView(DataSpreadView(path: path)) },
        "DistributionView": { path in AnyView(DistributionView(path: path)) },
        "JudgementView": { path in AnyView(JudgementView(path: path)) },
        "DataAnalysisQuiz1": { path in AnyView(DataAnalysisQuiz1(path: path)) },
        "DataAnalysisCredits1": { path in AnyView(DataAnalysisCredits1(path: path)) },

        "YoungModulusView": { path in AnyView(YoungModulusView(path: path)) },
        "YieldView": { path in AnyView(YieldView(path: path)) },
        "HookesLawView": { path in AnyView(HookesLawView(path: path)) },
        "StressStrainSliderView": { path in AnyView(StressStrainSliderView(path: path)) },
        "MaterialsQuiz1": { path in AnyView(MaterialsQuiz1(path: path)) },
        "MaterialsCredits1": { path in AnyView(MaterialsCredits1(path: path)) },

        "UsageView": { path in AnyView(UsageView(path: path)) },
        "DataSourceView": { path in AnyView(DataSourceView(path: path)) },

        "Hypothesis": { path in AnyView(HypothesisView(path: path)) },
        "ExperimentView": { path in AnyView(ExperimentView(path: path)) },
        "DataEntryView": { path in AnyView(DataEntryView(path: path)) },
        "ReflectionView": { path in AnyView(ReflectionView(path: path)) },

        "LinearModel": { path in AnyView(LinearModel(path: path)) },
        "QuadraticModel": { path in AnyView(QuadraticModel(path: path)) },
        "LogModel": { path in AnyView(LogModel(path: path)) },
        "PMCCView": { path in AnyView(PMCCView(path: path)) },
        "DataAnalysisQuiz2": { path in AnyView(DataAnalysisQuiz2(path: path)) },

        "ManufacturingCategoriesView": { path in AnyView(ManufacturingCategoriesView(path: path)) },
        "ComparisonView": { path in AnyView(ComparisonView(path: path)) },
        "PropertiesView": { path in AnyView(PropertiesView(path: path)) },
        "ProcessSelectionView": { path in AnyView(ProcessSelectionView(path: path)) },
        "CostView": { path in AnyView(CostView(path: path)) },
        "MaterialsQuiz2": { path in AnyView(MaterialsQuiz2(path: path)) },
        "MaterialsCredits2": { path in AnyView(MaterialsCredits2(path: path)) },

        "ExperimentEndView": { path in AnyView(ExperimentEndView(path: path)) }
    ]
}
