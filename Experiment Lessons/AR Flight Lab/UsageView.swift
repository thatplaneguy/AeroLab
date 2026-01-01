//
//  UsageView.swift
//  AeroLab
//
//  Created by Pranav on 25/12/2025.
//

import SwiftUI

struct UsageView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "AR Flight Lab",
            totalScreens: 7,
            currentScreenIndex: 2,
            title: "Using Flight Lab",
            showCard: true,
            onContinue: {
                path.append("DataSourceView")
            },
            onPrevious: {
                path.removeLast()
            },
            
        ) {
            Text("""
                In order to fully make advantage of Flight Lab, below is a set of instructions that describe the process on using this feature.
                
                1) Select a data source - choose between inputting your own flight experiment data (gathered from the paper plane experiment), or generating a set of sample data. Skip ahead to step 5 if you are generating a set of sample data.
                
                2) Select your independent and dependent variables.
                
                3) Select your measurement uncertainty.
                
                4) Make any last modifications.
                
                5) (Optional) Customise the graph with colours and chart type.
                
                6) View it in AR.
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
        UsageView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
