//
//  LessonTwoCreditsView.swift
//  AeroLab
//
//  Created by Pranav on 14/12/2025.
//

import SwiftUI

struct LessonTwoCreditsView: View {
    
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager
    
    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Control Systems",
            totalScreens: 5,
            currentScreenIndex: 5,
            title: "Quiz Explanation",
            showCard: true,
            onContinue: { path = NavigationPath() },
            onPrevious: { path.removeLast() }
        ) {
            
            if progressManager.hasCompletedQuiz(for: "Lesson 2 Control Systems")
            {
                
                Group {
                    Text("This section aims to go through the quiz if you did not understand a question.")
                        .bold()
                    
                    Text("\nQuestion 1 - Why are ailerons designed to move antagonistically?")
                        .bold()
                    
                    Text("The answer is: To create a lift imbalance between the wings that generates a rolling moment. This is because rolling an aircraft requires one wing to produce more lift than the other to produce the resultant rolling moment. Otherwise, the aircarft wouldn't roll.")
                    
                    Text("\nQuestion 2 - Why is rudder used during a coordinated turn?")
                        .bold()
                    
                    Text("The answer is: To counteract adverse yaw caused by differential drag from the lowered aileron. When rolling with ailerons, the aileron going down produces more lift, thus inducing more drag which pulls that wing backwards, yawing the nose away from the turn. By using the rudder that adds the yawing movement into the turn, it cancels the adverse yaw caused by the aileron and aligns the aircraft with its designated flight path.")
                    
                    Text("\nQuestion 3 - Which surface causes rotation about the axis parallel to the wings?")
                        .bold()
                    
                    Text("The answer is: Elevators. The axis that is parallel to the wngs is the pitch axis, and the nose up and nose down motion is the pitch motion which is controlled by the elevators.")
                    
                    Text("\nQuestion 4 - What does ω × 𝐼ω represent in Euler’s equation?")
                        .bold()
                    
                    Text("The answer is: Cross-axis coupling and gyroscopic effects caused by unequal inertia during rotation. This is because the aircraft is already rotating and so inertia is not the same in all directions, so rotation about one axis can induce moments upon another axis.")
                    
                    Text("\nQuestion 5 - An aircraft maintains a constant roll rate of p = 15º/s for 4 seconds. Which statement is correct?")
                        .bold()
                    
                    Text("The answer is: The aircraft rolls through 60° even though the roll acceleration is 0. The roll rate p is angular velocity. The roll angle is ∫p dt, so integrating p dt gives 15, and within the bounds of 4 and 0, 60 - 0 = 60, so the answer is 60º. Inertia affects ṗ but not p. Integrating ṗ gives p not the angle.")
                    
                    Text("\nQuestion 6 - Why does dihedral effect only act during sideslip?")
                        .bold()
                    
                    Text("The answer is: Because sideslip causes unequal angles of attack on the wings when dihedral is present. If there is no sideslip, there is the same volume of airflow on each wing so the AoA is the same, hence the same lift and hence no roll. With sideslip, there is a lift imbalance due to different airlows.")
                    
                    Text("\nQuestion 7 - Why do high-wing aircraft need less geometric dihedral?")
                        .bold()
                    
                    Text("The answer is: The fuselage and wing position naturally enhance the dihedral effect during sideslip. High wing aircarft have wings above the centre of gravity so the fuselage blocks airflow asymmetrically during sideslip which naturally creates a rolloing moment back to wings-level.")
        
                    Text("\nCredits: Lesson content made using my own knowledge and information from the NASA Glenn Research Center.")
                        .bold()
                }
                .foregroundColor(Color.colorGunMetal)
                .multilineTextAlignment(.leading)
                .lineSpacing(5)
            }
            else
            {
                Text("Please complete the quiz first.")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(Color.colorGunMetal)
                    .multilineTextAlignment(.leading)
                    .lineSpacing(5)
                    .padding(.horizontal, 20)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            
        }
    }
}

#Preview {
    NavigationStack {
        LessonTwoCreditsView(path: .constant(NavigationPath()))
            .environmentObject(ProgressManager.shared)
    }
}
