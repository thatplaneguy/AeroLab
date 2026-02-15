//
//  MaterialsQuiz2.swift
//  AeroLab
//
//  Created by Pranav on 14/02/2026.
//

import SwiftUI

struct MaterialsQuiz2: View {
    
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager
    
    private let lessonTwoQuiz = QuizData(
        questions: [
            
            QuizQuestion(
                question: "A client is developing a high-performance automotive engine and requires a steel crankshaft capable of withstanding repeated loading at high rotational speeds. The design team specifically wants improved fatigue resistance and enhanced internal grain alignment to reduce the risk of cracks forming over time. The geometry is relatively simple but the mechanical reliability requirement is extremely high. As the engineer responsible for process selection, which method would you recommend?",
                
                correctAnswer: "Closed-die forging as the compressive deformation refines and aligns the grain structure which improves fatigue strength and mechanical reliability.",
                wrongAnswers: [
                    "Sand casting as molten metal can easily fill complex shapes and requires less forming force during production.",
                    "Injection molding as it allows high repeatability and fast cycle times for large production volumes.",
                    "Metal additive manufacturing as it builds the geometry layer by layer without the need for deformation processing."
                ]
            ),
            
            QuizQuestion(
                question: "A client in the energy sector needs to manufacture a ceramic turbine component designed to operate at extremely high temperatures. The material chosen offers excellent thermal resistance but is highly brittle and cannot plastically deform without fracturing. The component includes complex curved surfaces and internal features. As the engineer responsible for process selection, which approach would be most appropriate?",
                correctAnswer: "Powder pressing followed by sintering, because brittle ceramics cannot be plastically formed and must be shaped in particulate form before thermal bonding.",
                wrongAnswers: [
                    "Hot rolling, because elevated temperatures increase ductility and allow the ceramic to deform plastically into shape.",
                    "Closed-die forging, because compressive forces improve internal strength and refine the grain structure.",
                    "Deep drawing, because thin-walled geometries can be formed efficiently through tensile deformation."
                ]
            ),
            
            QuizQuestion(
                question: "A company needs to manufacture 500,000 identical plastic housings with thin walls and precise geometry. Which manufacturing method is most appropriate?",
                correctAnswer: "Injection molding",
                wrongAnswers: [
                    "CNC machining",
                    "Sand casting",
                    "Manual composite lay-up"
                ]
            ),
            
            QuizQuestion(
                question: "A structural aluminium beam must have a constant cross-section along its entire length. Which forming process is most efficient?",
                correctAnswer: "Extrusion",
                wrongAnswers: [
                    "Forging",
                    "Blow molding",
                    "Powder sintering"
                ]
            ),
            
            QuizQuestion(
                question: "An aerospace bracket requires tight tolerances and excellent surface finish for mating components, but production volume is low. Which process is most appropriate?",
                correctAnswer: "CNC machining",
                wrongAnswers: [
                    "Stamping",
                    "High-pressure die casting",
                    "Rolling"
                ]
            ),
            
            QuizQuestion(
                question: "A designer reduces wall thickness significantly to minimise mass, but deformation during forming increases. What engineering principle is being challenged?",
                correctAnswer: "Structural stability during processing",
                wrongAnswers: [
                    "Thermal conductivity limits",
                    "Electrical resistivity constraints",
                    "Chemical corrosion resistance"
                ]
            )
        ]
    )
    
    var body: some View {
        GeometryReader { geo in
            LessonContainer(
                path: $path,
                projectTitle: "Lesson 2: Manufacturing & Forming",
                totalScreens: 8,
                currentScreenIndex: 7,
                title: "Lesson 2 Quiz",
                showCard: false,
                onContinue: { path.append("MaterialsCredits2") },
                onPrevious: { path.removeLast() }
            ) {
                QuizCardView(
                    height: geo.screenHeight * 0.68,
                    quiz: lessonTwoQuiz,
                    lessonID: "Lesson 2 Manufacturing & Forming"
                )
                .environmentObject(progressManager)
            }
        }
    }
}

#Preview {
    NavigationStack {
        MaterialsQuiz2(path: .constant(NavigationPath()))
            .environmentObject(ProgressManager.shared)
    }
}
