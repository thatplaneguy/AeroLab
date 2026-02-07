//
//  DataAnalysisQuiz1.swift
//  AeroLab
//
//  Created by Pranav on 24/12/2025.
//

import SwiftUI

struct DataAnalysisQuiz1: View {
    
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager
    
    private let lessonTwoQuiz = QuizData(
        questions: [
            QuizQuestion(
                question: "An aircraft’s true vertical acceleration varies continuously with time, but the IMU records values every 0.02 s. Which statement is most accurate?",
                correctAnswer: "The data is discrete and only approximates the true motion",
                wrongAnswers: ["The recorded data is continuous because the aircraft motion is continuous", "The data is discrete but perfectly represents the true motion","The data is continuous if the sampling rate is high enough", "None of the statements are true"],
            ),
            
            QuizQuestion(
                question: "Two datasets describe wing bending stress:\n- Dataset A:\n\tMean = 120 MPa, σ = 5 MPa\n- Dataset B:\n\tMean = 115 MPa, σ = 25 MPa\nMaterial failure occurs at 160 MPa. Which conclusion is most correct?",
                correctAnswer: "Dataset B presents higher failure risk",
                wrongAnswers: ["Dataset A is unsafe due to higher mean", "Dataset B is safer due to lower mean", "Both are equally safe", "There is insufficient information"],
            ),

            QuizQuestion(
                question: "Which scenario is least likely to represent random noise?",
                correctAnswer: "Correlation with airspeed",
                wrongAnswers: ["White spectral content across frequencies", "Zero mean over long durations", "Irreproducibility across runs", "Symmetry about the mean"],
            ),
            
            QuizQuestion(
                question: "A dataset has a skewed distribution with a mean of µ and a finite variance. Random samples with size n are taken, and the sample mean, x̄, is calculated. Which statement is the most accurate as n → ∞",
                correctAnswer: "The distribution of x̄ tends to normal and centred at µ",
                wrongAnswers: ["The distribution of x̄ remains skewed but with smaller spread", "The distribution of x̄ becomes uniform", "The distribution of x̄ tends to normal only if the dataset is also normal", "The distribution of x̄ tends to normal but is centred at the median."],
            ),
            
            QuizQuestion(
                question: "A single data point indicates transient loss of lift during a test. It cannot be reproduced. What is the best course of action?",
                correctAnswer: "Flag and investigate potential physical mechanisms",
                wrongAnswers: ["Increase sample size until it disappears", "Ignore it because it’s statistically insignificant", "Treat it as sensor error", "Remove it due to irreproducibility"],
            ),
            
            QuizQuestion(
                question: "A dataset from a sensor has a stable mean but increasing variance as airspeed increases. What does this most strongly suggest?",
                correctAnswer: "A scaling physical instability",
                wrongAnswers: ["Sensor noise increases with speed", "An improper test", "Central tendency breakdown", "Quantisation error"],
            ),
            
            QuizQuestion(
                question: "A discrete uniform distribution is repeatedly averaged in groups of 40. Which outcome is expected?",
                correctAnswer: "The distribution approaches normality",
                wrongAnswers: ["The result remains uniform", "The distribution becomes triangular", "The variance increases", "Extremes become more frequent"],
            ),
            
            QuizQuestion(
                question: "Why can aggressive smoothing be dangerous in flight data analysis?",
                correctAnswer: "It removes high-frequency instabilities",
                wrongAnswers: ["It increases variance", "It introduces bias", "It exaggerates noise", "It violates sampling theory"],
            ),
            
            QuizQuestion(
                question: "How should engineers interpret data?",
                correctAnswer: "Extremes define safety",
                wrongAnswers: ["Averages determine performance", "Large datasets remove uncertainty", "Outliers are errors by default", "Normal distributions are ideal"],
            ),
            
        ]
    )
    
    var body: some View {
        GeometryReader
        { geo in
            LessonContainer(
                path: $path,
                projectTitle: "Lesson 1: Basic Data Analysis",
                totalScreens: 8,
                currentScreenIndex: 7,
                title: "Lesson 1 Quiz",
                showCard: false,
                onContinue: { path.append("DataAnalysisCredits1") },
                onPrevious: { path.removeLast() }
            ) {
                QuizCardView(
                    height: geo.screenHeight * 0.68,
                    quiz: lessonTwoQuiz,
                    lessonID: "Lesson 1 Basic Data Analysis"
                )
                .environmentObject(progressManager)
            }
        }
    }
}

#Preview {
    NavigationStack {
        DataAnalysisQuiz1(path: .constant(NavigationPath()))
            .environmentObject(ProgressManager.shared)
    }
}
