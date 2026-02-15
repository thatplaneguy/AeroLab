//
//  MaterialsQuiz1.swift
//  AeroLab
//
//  Created by Pranav on 14/02/2026.
//

import SwiftUI

struct MaterialsQuiz1: View {

    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    private let lessonOneQuiz = QuizData(
        questions: [

            QuizQuestion(
                question: "A wing of fixed volume is manufactured from two candidate materials. Both satisfy strength requirements. Which property most directly determines fuel efficiency?",
                correctAnswer: "Density",
                wrongAnswers: [
                    "Young’s modulus",
                    "Ultimate tensile stress",
                    "Thermal conductivity",
                    "Poisson’s ratio"
                ]
            ),

            QuizQuestion(
                question: "For a linear elastic material in tension, the gradient of the stress–strain graph represents:",
                correctAnswer: "Young’s modulus",
                wrongAnswers: [
                    "Density",
                    "Failure stress",
                    "Strain energy",
                    "Elastic limit"
                ]
            ),

            QuizQuestion(
                question: "If two materials experience identical stress but one exhibits double the strain, what can be concluded?",
                correctAnswer: "It has half the Young’s modulus",
                wrongAnswers: [
                    "It has double the density",
                    "It will fail earlier",
                    "It stores less strain energy",
                    "It is beyond elastic limit"
                ]
            ),

            QuizQuestion(
                question: "A polymer shows a curved stress–strain graph while steel shows a straight line. We can conclude that:",
                correctAnswer: "The polymer is non-linear elastic within that range",
                wrongAnswers: [
                    "The polymer is stronger",
                    "Steel has lower density",
                    "The polymer cannot deform elastically",
                    "Steel does not obey Hooke’s Law"
                ]
            ),

            QuizQuestion(
                question: "A wing built from steel instead of carbon fibre has three times the mass for the same volume. The most immediate aerodynamic consequence is:",
                correctAnswer: "Increased required lift",
                wrongAnswers: [
                    "Reduced drag coefficient",
                    "Lower structural stress",
                    "Reduced strain",
                    "Improved fuel economy"
                ]
            ),

            QuizQuestion(
                question: "Which material index is most appropriate when selecting a material for minimum mass under bending stiffness constraints?",
                correctAnswer: "High Young’s modulus to density ratio",
                wrongAnswers: [
                    "High density to modulus ratio",
                    "High ultimate strength only",
                    "Low strain at failure",
                    "High thermal resistance"
                ]
            ),

            QuizQuestion(
                question: "Under identical force and cross-sectional area, which material produces the smallest extension?",
                correctAnswer: "The one with the highest Young’s modulus",
                wrongAnswers: [
                    "The one with the lowest density",
                    "The one with the highest strain",
                    "The one with lowest yield stress",
                    "The one with highest Poisson’s ratio"
                ]
            ),

            QuizQuestion(
                question: "If applied force doubles and the material remains within the elastic region, strain will:",
                correctAnswer: "Double",
                wrongAnswers: [
                    "Remain constant",
                    "Quadruple",
                    "Increase non-linearly",
                    "Halve"
                ]
            ),

            QuizQuestion(
                question: "Why is aluminium often preferred over steel in aircraft structures despite lower stiffness?",
                correctAnswer: "Its significantly lower density improves structural efficiency",
                wrongAnswers: [
                    "It has higher Young’s modulus",
                    "It does not deform elastically",
                    "It has zero fuel penalty",
                    "It experiences no stress under load"
                ]
            ),

            QuizQuestion(
                question: "During material selection for an aircraft wing, all suitable materials have the same strength. Which factor then becomes the dominant driver?",
                correctAnswer: "Mass minimisation while maintaining stiffness",
                wrongAnswers: [
                    "Maximising strain",
                    "Increasing applied force tolerance indefinitely",
                    "Maximising density",
                    "Eliminating elastic behaviour"
                ]
            )
        ]
    )

    var body: some View {
        GeometryReader { geo in
            LessonContainer(
                path: $path,
                projectTitle: "Lesson 1: Properties & Selection",
                totalScreens: 7,
                currentScreenIndex: 6,
                title: "Lesson 1 Quiz",
                showCard: false,
                onContinue: { path.append("MaterialsCredits1") },
                onPrevious: { path.removeLast() }
            ) {
                QuizCardView(
                    height: geo.screenHeight * 0.68,
                    quiz: lessonOneQuiz,
                    lessonID: "Lesson 1 Properties & Selection"
                )
                .environmentObject(progressManager)
            }
        }
    }
}

#Preview {
    NavigationStack {
        MaterialsQuiz1(path: .constant(NavigationPath()))
            .environmentObject(ProgressManager.shared)
    }
}
