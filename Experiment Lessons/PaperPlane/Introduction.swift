//
//  Introduction.swift
//  AeroLab
//
//  Created by Pranav on 01/01/2026.
//

import SwiftUI

struct Introduction: View {
    @ObservedObject var project: Project
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: project.title,
            totalScreens: 5,
            currentScreenIndex: 1,
            title: "Introduction to Experimenting",
            showCard: true,
            onContinue: {
                path.append("Hypothesis")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            Text("""
            Experiments aren't about trying to get the nicest graph. They are about isolating the relationship and seeing how one variable affects another in different conditions. This page will walk you through the basics of experimenting.
            
            Variables:
            Every experiment has 3 types of variables
                - Independent Variable > The variable you are trying to change
                - Dependent Variable > The outcome that you are measuring
                - Controlled Variable > The conditions that must stay the same to see the effect of only the independent variable.
            
            If more then one variable changes at once, there is no longer a defined relationship.
            
            Repeats:
            Repeats are necessary in order to make a set of data trustworthy, as no singular measurement is exact.
            The higher the number of repeats, the better the estimation of the 'true relationship' is.
            
            Errors and Uncertainty:
            Errors come in two forms
                - Random Errors: eg Inconsistencies in launch power or height, random air currents, sensor noise etc.
                - Systematic Errors: A biased setup or a flawed method.
            
            Uncertainties usually arise from measurements. For example, in a experiment with 3 repeats, we get 3 values for the distance a paper plane travels when its mass is 10g.
            They are:
            10m, 15m, 20m
            
            This data set has a large uncertainty. To calculate the uncertainty, find the range and half it. As we are finding the mean value at 10g, the mean of these 3 values is 15m. The range is 10, so the uncertainty is ±5, hence at 10g, the plane's distance is 15 ±5m.
            
            Uncertainties can happen in measurements as well. For example, in a ruler with a resolution 1mm, the uncertainty would be ±0.5mm. 
            
            If your measurement involves two readings, consider whether their uncertainties are independent and how they should be combined.
            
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
        Introduction(
            project: Project(title: "Paper Plane Experiment", category: "Experiment"),
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
