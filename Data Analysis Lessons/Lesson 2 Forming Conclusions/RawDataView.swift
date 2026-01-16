//
//  RawDataView.swift
//  AeroLab
//
//  Created by Pranav on 05/01/2026.
//

import SwiftUI

struct RawDataView: View {
    @ObservedObject var project: Project
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: project.title,
            totalScreens: 8,
            currentScreenIndex: 1,
            title: "Raw Data",
            showCard: true,
            onContinue: {
                path.append("DiscreteContinuousView")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            Text("""
                When you carry out an experiment, you collect raw data - individual measurements (or data points), such as distance flown, time in the air, mass, or wingspan. 
                Whilst raw data is essential to forming a conclusion, on its own it is often unreliable.
                    - Points seldom line up perfectly
                    - Repeated trials provide different results each time
                    - Noise can conceal underlying behaviour
                
                Scatter plots can show a trend but not the reason behind that trend.
                This moves us onto trendlines.
                
                Trendlines act as a hypothesis about how the system behaves under these conditions. When fitting a curve (or line) to data you are essentially applying a mathematical relationship between the involved variables of the experiment. You may be wondering, however, how you know which model to choose.
                
                Linear Models:
                In a linear model, there is a direct proportional relationship. They are typically used in small angle approximations, or in limited ranges (such as in a short space of time) where behaviour is approximately proportional. Whilst they are useful, there are often many assumptions and constraints made in a linear model. Rarely are models truly linear.
                
                Quadratic Models:
                Quadratic Models are common within mechanics and aerodynamics. They are present when an motion is influence by gravity, relationships between energy, or an optimal maximum or minimum point.
                For example - launch angle vs projectile angle.
                
                A quadratic curve's turning point highlights the optimum (or limit) in the system. You can find this point through differentiation. 
                
                Higher-Order Models:
                Polynomials with a higher order can fit lots of datasets, but introduce new complications. They perform poorly outside measured data, and usually follow noise rather than physics.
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
        RawDataView(
            project: Project(title: "Lesson 2: Forming Conclusions", category: "Data Analysis"),
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
