//
//  AxesMaths.swift
//  AeroLab
//
//  Created by Pranav on 12/12/2025.
//

import SwiftUI

struct AxesMaths: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Control Systems",
            totalScreens: 5,
            currentScreenIndex: 3,
            title: "The Maths Behind Flight",
            showCard: true,
            onContinue: {
                path.append("DihedralEffect")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            Text("""
                The rotation of a rigid body (such as an aircraft in this case) follows Euler's Rotational Equations. Euler's Equation for the rotation of a rigid body is as follows:
                
                                        𝐼ω˙ + ω × (Iω) = M
                
                Similar to Newton's Second Law (F = ma), this equation describes the rotational version (for spinning objects like aircraft). This equation describes the rate of change of rotation (in terms of roll, pitch, and yaw), by accounting for both the torque acting on it, the shape of the aircraft, and the distribution of mass on the aircraft.
                
                ω resembles a vector of angular velocities, that combines both
                p - roll rate
                q - pitch rate
                r - yaw rate
                
                It is not the aircraft's angle but how fast each orientation is changing.
                Simply put, it shows how fast the aircraft is rotating about each axis.
                
                ω˙ is a vector of the time derivative of the above (dω / dt) - ie the rate of change of roll, pitch, and yaw with respect to time.
                
                𝐼 is the inertia tensor. It is a matrix that describes how hard it is to rotate the aircraft about each axis. For example a longer and thinner aircraft has low roll inertia (and so is easier to roll), but a higher yaw inertia (so harder to yaw).
                
                M resembles the aerodynamic moments. It is composed of 
                L - Roll moments (caused by ailerons and the dihedral effect (explained later))
                M - Pitch moments (caused by elevators)
                N - Yaw moments (caused by the rudder and sideslip (explained later))
                
                ω × (𝐼ω) represents the gyroscopic and cross-axis coupling (axes affecting each other). Essentially, if the aircraft is already rotating, and the inertia isn't the same in all directions (ie not in equilibrium), then rotation about one axis can induce rotation about another. To understand this better, try to spin a book in your hand and then try to tilt it - it starts to resist and spin in unexpected directions. This is what this part resembles.
                
                Overall, the equation states:
                The aerodynamic torques is equal to the aircraft's angular acceleration scaled by inertia multiplied by the effects of rotating.
                
                This equation describes why planes bank into turns; why yaw affects roll; why pitch can couple into roll at high speeds. It is used in simulators and autopilot.
                
                
                As said before, ω is not the aircraft's angle, but rather how fast that particular orientation is changing. However, with integrating with respect to time, we can get the actual angles of roll, pitch, and yaw.
                
                The roll angle is ∫p dt, which gives pt. For example. if the aircraft has a roll rate of p = 20º/s for 3 seconds, ∫20 dt = 20 x 3 = 60º, so it's rolled 60º.
                
                Similarly, the pitch angle is ∫q dt and the yaw angle is ∫r dt. 
                
                Using 𝐼ω˙ + ω × (Iω) = M, and solving for ω˙, we get how p,q, r are changing (p˙, q˙, r˙) 
                
                By integrating with respect to time, so p = ∫p˙​ dt, q =∫q˙ dt, and r = ∫r˙dt. Now, like before, we can again integrate with respect to time to get the angle of roll, pitch, and yaw.
                
                Using both integration and differentiation, we can manipulate equations for calculations for autopilot and simulations. 
                
                Similar to this, integrating acceleration (with respect to time), gives velocity, and integrating velocity (with respect to time) gives displacment, and differentiation (with respect to time) is the reverse of this (ie displacement gives velocity, etc)
                
                The same principles are used here.
                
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
        AxesMaths(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
