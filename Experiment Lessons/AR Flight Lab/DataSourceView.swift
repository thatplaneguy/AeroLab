//
//  DataSourceView.swift
//  AeroLab
//
//  Created by Pranav on 25/12/2025.
//

import SwiftUI

struct DataSourceView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager
    
    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "AR Flight Lab",
            totalScreens: 7,
            currentScreenIndex: 3,
            title: "Select a Data Source",
            showCard: false,
            showContinueButton: false,
            onContinue: {},
            onPrevious: {
                path.removeLast()
            },
            
        ) {
            PickerView { data in
                progressManager.startNewExperiment(data)
                path.append("CustomiseView")
            }
        }
    }
}

#Preview {
    NavigationStack {
        DataSourceView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
