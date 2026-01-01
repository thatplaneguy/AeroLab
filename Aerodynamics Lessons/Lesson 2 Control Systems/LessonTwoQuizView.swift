//
//  LessonTwpQuizView.swift
//  AeroLab
//
//  Created by Pranav on 14/11/2025.
//

import SwiftUI

struct LessonTwoQuizView: View {
    
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager
    
    private let lessonTwoQuiz = QuizData(
        questions: [
            QuizQuestion(
                question: "Which statement best explains why ailerons are designed to move antagonistically?",
                correctAnswer: "To create a lift imbalance between the wings that generates a rolling moment",
                wrongAnswers: ["To increase total lift during turns by deflecting both wings asymmetrically", "To reduce drag on the raised wing while maintaining lift on the lowered wing","To stabilise yaw caused by elevator deflection during climb", "To compensate for nose-heavy mass distribution during straight flight"],
            ),
            
            QuizQuestion(
                question: "During a coordinated turn, why is the rudder applied in addition to the ailerons?",
                correctAnswer: "To counteract adverse yaw caused by differential drag from the lowered aileron",
                wrongAnswers: ["To increase lift on the inner wing and tighten the turn radius", "To provide the primary steering force while the ailerons stabilise roll","To prevent the aircraft from pitching down due to asymmetric lift", "To maintain longitudinal stability during changes in airspeed"],
            ),
            
            QuizQuestion(
                question: "Which control surface causes rotation about the axis that is parallel to the plane of the wings and results in the aircraft’s nose moving up or down?",
                correctAnswer: "Elevators",
                wrongAnswers: ["Ailerons", "Rudder", "Horizontal Stabilisers"],
            ),
            
            QuizQuestion(
                question: "What does the term ω × 𝐼ω physically represent in Euler’s rotational equation for an aircraft?",
                correctAnswer: "Cross-axis coupling and gyroscopic effects caused by unequal inertia during rotation",
                wrongAnswers: ["The total aerodynamic torque produced by control surfaces", "The aircraft’s angular acceleration scaled equally across all axes", "The resistance to rotation due to air density and drag", "The rate of change of position"],
            ),
            
            QuizQuestion(
                question: "An aircraft maintains a constant roll rate of p = 15º/s for 4 seconds. Which statement is correct?",
                correctAnswer: "The aircraft rolls through 60º even though the roll acceleration is 0",
                wrongAnswers: ["The roll angle remains zero because angular acceleration is zero", "The roll angle depends on the inertia tensor during constant rotation", "You must integrate p˙, not p to get the roll angle", "The roll angle cannot be determined without knowing yaw and pitch rates"],
            ),
            
            QuizQuestion(
                question: "Which statement best explains why the dihedral effect produces a rolling moment only during sideslip?",
                correctAnswer: "Because sideslip causes unequal angles of attack on the wings when dihedral is present",
                wrongAnswers: ["Because dihedral directly changes lift even when airflow is perfectly aligned", "Because sideslip increases yaw rate, which directly causes roll", "Because dihedral angle increases the aircraft’s total lift during disturbances"],
            ),
            
            QuizQuestion(
                question: "Why do high-wing aircraft often require less geometric dihedral than low-wing aircraft to achieve similar lateral stability?",
                correctAnswer: "The fuselage and wing position naturally enhance the dihedral effect during sideslip",
                wrongAnswers: ["High-wing aircraft experience less sideslip due to higher lift", "Dihedral is structurally harder to implement on high-wing aircraft", "High-wing aircraft rely primarily on the rudder for roll stability"],
            ),
            
        ]
    )
    
    var body: some View {
        GeometryReader
        { geo in
            LessonContainer(
                path: $path,
                projectTitle: "Lesson 2: Control Systems",
                totalScreens: 5,
                currentScreenIndex: 4,
                title: "Lesson 2 Quiz",
                showCard: false,
                onContinue: { path.append("LessonTwoCreditsView") },
                onPrevious: { path.removeLast() }
            ) {
                QuizCardView(
                    height: geo.screenHeight * 0.68,
                    quiz: lessonTwoQuiz,
                    lessonID: "Lesson 2 Control Systems"
                )
                .environmentObject(progressManager)
            }
        }
    }
}

#Preview {
    NavigationStack {
        LessonTwoQuizView(path: .constant(NavigationPath()))
            .environmentObject(ProgressManager.shared)
    }
}
