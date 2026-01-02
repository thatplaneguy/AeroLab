//
//  HypothesisView.swift
//  AeroLab
//
//  Created by Pranav on 01/01/2026.
//

import SwiftUI

struct HypothesisView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Paper Plane Experiment",
            totalScreens: 5,
            currentScreenIndex: 2,
            title: "Hypothesising",
            showCard: true,
            onContinue: {
                path.append("ExperimentView")
            },
            onPrevious: {
                path.removeLast()
            },

        ) {
            Text("""
                Every experiment starts with a question. Good questions are specific, testable, and test a relationship not a result.
                
                An example of a poor hypothesis question:
                "Which plane flies best?"
                
                What quantifies best? Is it the distance it travels, how elegent it flies, the maximum height it reaches, whether it flies in a straight line, how fast it flies, etc. 
                
                A good hypothesis question:
                "How does the wingspan of an aircraft affect its horizontal flight distance?"
                
                This question is specific, and tests the relationship between two variables only - the wingspan and the horizontal distance. The thing we are changing is the wingspan, so this is the independent variable. The dependent variable is the horizontal flight distance as it physically depends on the plane's wingspan. One example of a controlled variable would be the aircraft's mass, as changing this would invalidate the experiment because multiple variables are being changed simultaneously.
                
                In this experiment, you will plan, hypothesise, and carry out your own paper plane experiment, whilst collecting data, measuring uncertainties, and taking repeats.
                
                Starting with the plan, what do you want to test? Remember, every experiment starts with a question.
                
                Some starting ideas:
                How does the wingspan of an aircraft affect its horizontal flight distance?
                How does the wingspan of an aircraft affect its flight time?
                How does an aircraft's mass affect its horizontal flight distance?
                How does an aircarft's launch angle affect its horizontal flight distance?
                
                These are some example ideas, however you are free to (and encouraged to) create your own.
                
                Once you have thought of a hypothesis question, think about what the independent and dependent variables should be. 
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
        HypothesisView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
