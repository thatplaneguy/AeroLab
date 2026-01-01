//
//  LessonOneQuizView.swift
//  AeroLab
//
//  Created by Pranav on 01/11/2025.
//

import SwiftUI

struct LessonOneQuizView: View {
    
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager
    
    private let lessonOneQuiz = QuizData(
        questions: [
            QuizQuestion(
                question: "Which force opposes the weight of an airplane during flight?",
                correctAnswer: "Lift",
                wrongAnswers: ["Drag", "Thrust", "Friction"]
            ),
            QuizQuestion(
                question: "What is the function of flaps during flight?",
                correctAnswer: "Increase lift",
                wrongAnswers: ["Provide structural stability", "Improve aesthetics", "Increase thrust"]
            ),
            QuizQuestion(
                question: "What does Bernoulli's Principle explain?",
                
                correctAnswer: "As the speed of a fluid increases, pressure decreases",
                wrongAnswers: ["As the speed of a fluid increases, pressure increases", "Pressure is independent of speed", "Fluids flow from low pressure to high pressure"]
            ),
            QuizQuestion(
                question: "Why is lift experienced?",
                
                correctAnswer: "Air moves faster over the top surface than the bottom, creating a pressure difference",
                wrongAnswers: ["Air moves slower on top than bottom", "There is no pressure difference", "Lift is generated only by thrust"]
            ),
            QuizQuestion(
                question: "Which forces are in equilibrium during cruise?",
                correctAnswer: "Lift & Weight, Thrust & Drag",
                wrongAnswers: ["Lift & Thrust", "Thrust & Drag only","None of them"],
            )
        ]
    )
    
    var body: some View {
        GeometryReader
        { geo in
            LessonContainer(
                path: $path,
                projectTitle: "Lesson 1: Basic Flight Principles",
                totalScreens: 5,
                currentScreenIndex: 4,
                title: "Lesson 1 Quiz",
                showCard: false,
                onContinue: { path.append("LessonOneCreditsView") },
                onPrevious: { path.removeLast() }
            ) {
                QuizCardView(
                    height: geo.screenHeight * 0.68,
                    quiz: lessonOneQuiz,
                    lessonID: "Lesson 1 Flight Basics"
                )
                .environmentObject(progressManager)
            }
        }
    }
}

#Preview {
    NavigationStack {
        LessonOneQuizView(path: .constant(NavigationPath()))
            .environmentObject(ProgressManager.shared)
    }
}
