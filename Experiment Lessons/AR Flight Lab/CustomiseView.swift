//
//  CustomiseView.swift
//  AeroLab
//
//  Created by Pranav on 26/12/2025.
//

import SwiftUI

struct CustomiseView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager
    let onCustomizationComplete: (ExperimentData, GraphCustomizationModel) -> Void
    
    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "AR Flight Lab",
            totalScreens: 7,
            currentScreenIndex: 4,
            title: "Customize Your Graph",
            showCard: false,
            showContinueButton: false,
            onContinue: {},
            onPrevious: {
                path.removeLast()
            },
            
        ) {
            if let experimentData = progressManager.currentExperimentData {
                GraphCustomizationView(
                    experimentData: experimentData,
                    onCustomizationComplete: { customization in
                        onCustomizationComplete(experimentData, customization)
                        path.append("ARViewer")
                    }
                )
            } else {
                Text("No experiment data available")
            }

        }
    }
}

#Preview {
    NavigationStack {
        CustomiseView(
            path: .constant(NavigationPath())
        ) { data, customization in
            print("Customization completed for experiment \(data.id)")
        }
        .environmentObject(ProgressManager.shared)
    }
}
