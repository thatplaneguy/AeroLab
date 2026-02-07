//
//  DataAnalysisQuiz2.swift
//  AeroLab
//
//  Created by Pranav on 30/01/2026.
//

import SwiftUI

struct DataAnalysisQuiz2: View {
    
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager
    
    private let lessonTwoQuiz = QuizData(
        questions: [
            
            QuizQuestion(
                question: "A scatter plot shows an approximately straight-line trend for small values of x, but curves away at larger x. What is the most appropriate engineering interpretation?",
                correctAnswer: "A linear model is valid only over a limited range",
                wrongAnswers: [
                    "The linear model is incorrect and should never be used",
                    "The data must be random noise",
                    "A linear model will become accurate with more data",
                    "The curvature is caused by measurement error"
                ]
            ),
            
            QuizQuestion(
                question: "Which feature of a dataset most strongly suggests a quadratic relationship?",
                correctAnswer: "The presence of a clear maximum or minimum",
                wrongAnswers: [
                    "A high PMCC value",
                    "Small random scatter",
                    "A constant gradient",
                    "Uniform spacing between points"
                ]
            ),
            
            QuizQuestion(
                question: "After plotting log(y) against log(x), the data forms a straight line. What does this most directly indicate?",
                correctAnswer: "The original relationship follows a power law",
                wrongAnswers: [
                    "The data is linear with noise",
                    "The experiment contains systematic error",
                    "The variables are uncorrelated",
                    "A quadratic model is required"
                ]
            ),
            
            QuizQuestion(
                question: "A dataset has r = 0.98 for a linear fit, but the model contradicts known physics. What is the correct conclusion?",
                correctAnswer: "The correlation is strong but the model is not valid",
                wrongAnswers: [
                    "The model is correct due to high r",
                    "The physics must be wrong",
                    "The data should be smoothed further",
                    "The relationship is causal"
                ]
            ),
            
            QuizQuestion(
                question: "When interpreting raw experimental data, which approach best reflects engineering judgement?",
                correctAnswer: "Identify trends while considering uncertainty and physical context",
                wrongAnswers: [
                    "Trust the average value only",
                    "Discard outliers immediately",
                    "Fit the model with the highest r value",
                    "Assume noise explains all deviations"
                ]
            ),
            
        ]
    )
    
    var body: some View {
        GeometryReader { geo in
            LessonContainer(
                path: $path,
                projectTitle: "Lesson 2: Forming Conclusions",
                totalScreens: 6,
                currentScreenIndex: 6,
                title: "Lesson 2 Quiz",
                showCard: false,
                onContinue: { path = NavigationPath() },
                onPrevious: { path.removeLast() }
            ) {
                QuizCardView(
                    height: geo.screenHeight * 0.68,
                    quiz: lessonTwoQuiz,
                    lessonID: "Lesson 2 Forming Conclusions"
                )
                .environmentObject(progressManager)
            }
        }
    }
}

#Preview {
    NavigationStack {
        DataAnalysisQuiz2(path: .constant(NavigationPath()))
            .environmentObject(ProgressManager.shared)
    }
}
