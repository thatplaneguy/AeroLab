//
//  AxesView.swift
//  AeroLab
//
//  Created by Pranav on 02/11/2025.
//

import SwiftUI

struct AxesView: View {
    @ObservedObject var project: Project
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: project.title,
            totalScreens: 5,
            currentScreenIndex: 1,
            title: "Three Axes of Flight",
            showCard: true,
            onContinue: {
                path.append("PrimaryControlView")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            Text("""
                In the last lesson, we learnt about the (basic) forces acting on an aircraft during the stages of flight. In this section, you will learn about the manipulation of forces using control surfaces. These are the Ailerons, Elevators, and the Rudder.
                
                The Ailerons are located towards the end of each wing, mounted on the rear. They are antagonistic, meaning that when one aileron is raised, the opposing aileron is lowered. This is done in order to increase the lift on one wing, whilst simultaneously decreasing the lift on the other wing. This, in turn, creates a rotational force which causes the aircraft to rotate left and right.
                
                The Elevators are located on the tail of the aircraft and serve two important purposes. On one hand, they are used to provide structural stability for the aircraft, by producing a downward force on the tail that compensates for the nose-heavy section. The second, more commonly known function, is to change the pitch of the aircraft (up or down) to make it climb or descend. The elevators are commonly confused with the horizontal stabilisers (which we will learn about later), but they serve different purposes.
                
                The Rudder (or Yaw) is located on the tail of the aircraft, steering the nose of the aircraft left and right (similar to a boat). However, the rudder is not used as the primary method of steering. Rather, it is used to counteract the drag caused by a lowered aileron during a turn. A turn causes the airplane to point away from the direction of movement, which the rudder tries to correct.
                
                Visualise the airplane as an arrow in order to understand the ways in which a plane can turn.
                From a top down view, (like a normal arrow), imagine the arrow spinning in a circle, like a clock hand. This is the axis upon which the rudder acts on. Now imagine facing the arrow head from a head on view, and it tilting up and down - these are the elevators. Now, from this same positon, imagine the arrow rotating around the centre of its head (like a spinning log). This is the axis upon which the ailerons.
                In more scientific terms, the axes are the following: lateral axis, longitudinal axis, and vertical axis.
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
        AxesView(
            project: Project(title: "Lesson 2: Control Systems", category: "Aerodynamics"),
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
