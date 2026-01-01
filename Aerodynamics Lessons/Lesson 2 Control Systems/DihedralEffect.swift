//
//  DihedralEffect.swift
//  AeroLab
//
//  Created by Pranav on 14/12/2025.
//

import SwiftUI

struct DihedralEffect: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Control Systems",
            totalScreens: 5,
            currentScreenIndex: 2,
            title: "The Dihedral Effect",
            showCard: true,
            onContinue: {
                path.append("LessonTwoQuizView")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            Text("""
                To learn about the Dihedral Effect, we first need to know what sideslip is. In terms of vectors, sideslip occurs when the aircraft's velocity vector is not aligned with its longitudinal axis. This can be caused by a multitude of things, such as a gust of crosswind, a poor turn, the use of rudder input without a matching roll, or asymmetric thrust (for example, through engine failure).
                The sideslip angle, β, is the angle between the aircraft's longitudinal axis and its relative airflow. Note that sideslip is not the same as the yaw rate, and you can have sideslip without any yaw acceleration. 
                
                Moving on, the dihedral angle is the geometric upward angle of the wings relative to the horizontal. This angle is fixed by the aircraft's structure and does not change under normal conditions. Essentially, it shows how 'tilted' the wings are compared to the horizontal plane, and cannot be affected by 'normal' factors during flight (such as sideslip).
                
                If the wings slope upwards, there is a positive dihedral. If the wings are flat, there is no dihedral, and if the wings slope downwards, there is a negative dihedral (called the anhedral).
                
                The Dihedral Effect is a behavior caused by aerodynamics. It is the rolling moment produced when the aircraft experiences a sideslip. If the aircraft is perfectly aligned with the airflow, the Dihedral Effect does nothing. 
                
                For example, if an aircraft has a positive dihedral, (so its wings slope upwards), and there is a disturbance that causes a right sideslip (such as a gust of wind), the right wing will become more exposed to the airflow, and the left wing becomes more shielded. Thus, the effective angle of attack acting on each wing will change; whilst the AoA on the right wing increases, the AoA on the left wing will decrease. Because of this, there is now a difference in lift, so the right wing will generate more lift, causing a  rolling moment, that causes the aircraft to roll left, opposing the initial sideslip. The dihedral angle enables the Dihedral Effect, but only in the presence of sideslip. 
                
                This notion is also why some aircraft appear to be 'easier' to fly. For example, if a disturbance such as a sideslip leads to a rolling moment to the aircraft, yet the aircraft naturally returns towards wings-level, then we say that the aircraft is to have positive lateral static stability, and so it is 'more forgiving' to fly as the aircraft tends towards wings-level.
                
                The contributers to the Dihedral Effect include:
                    - Geometric dihedral, such as an upward wing angle
                    - Wing sweep, as swept wings increase the Dihedral Effect (which is why often have little to no visible dihedral)
                    - Wing position, as high-wing aircraft have more Dihedral Effect whilst low-wing aircraft have a weaker natural stability and hence require a more geometric dihedral.
                    - Fuselage and vertical tail interactions, as they alter airflow during sideslip and can contribute to additional rolling moments.
                
                The Dihedral Effect is a combined result of wing geometry, sweep, and aircraft configuration. In flight dynamics, the dihedral effect is quantified by the rolling moment coefficient due to sideslip, dCl/dβ (how strongly rolling moment changes with sideslip).
                
                Dihedral must also be balanced however, as too much dihedral can cause a slow roll response, reduced authority, and poor handling at high performance.
                Conversely, too little dihedral and anhedral can cause reduced lateral stability, active control, but better roll performance.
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
        DihedralEffect(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
