//
//  ARViewer.swift
//  AeroLab
//
//  Created by Pranav on 28/12/2025.
//

import SwiftUI
import RealityKit
import ARKit

struct ARViewer: View {
    let experimentData: ExperimentData
    let customization: GraphCustomizationModel
    let onContinue: () -> Void
    
    var body: some View {

        let chart = ChartView(
            experimentData: experimentData,
            customization: customization
        )

        ARChartContainer(
            model: chart.computedModel,
            customization: customization,
            onContinue: onContinue
        )
    }
}

