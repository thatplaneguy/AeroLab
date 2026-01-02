//
//  ExperimentView.swift
//  AeroLab
//
//  Created by Pranav on 01/01/2026.
//

import SwiftUI

struct ExperimentView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Paper Plane Experiment",
            totalScreens: 5,
            currentScreenIndex: 3,
            title: "Carrying out the experiment",
            showCard: true,
            onContinue: {
                path.append("DataEntryView")
            },
            onPrevious: {
                path.removeLast()
            },

        ) {
            Text("""
                You've now designed your experiment. 
                
                Since this experiment is based off of throwing paper planes, you need to first start with folding paper into the paper airplanes.
                
                If you are changing the mass, think about how you could add or remove mass from the plane. One such example is using paperclips in order to increase the mass, and control the position. Inevitably there will be a change in surface area however it is paramount that you try as best as possible to keep the changes to a minimum. 
                
                Once you've folded and got your paper airplane(s), think about what you are controlling. If you are testing launch angle, then only change the angle, not the height, not the power, not the environment. It is also up to you what the steps are in (for example, throwing at 90º, 80º 70º etc, or 90º, 85º, ...)
                Try to keep changes in your environment to a minimum, such as doing it in an closed, indoor space (with room for the paper plane to fly).
                
                Variation that you don't control becomes noise that you can't explain.
                
                Take repeats and calculate a mean for each increment of value, as this helps mitigate random error and identify outliers.
                
                Record data exactly as you measure it without any changing or smoothing. Collect all data first and then work on averages. 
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
        ExperimentView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
