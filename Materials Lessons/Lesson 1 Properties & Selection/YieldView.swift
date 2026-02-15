//
//  YieldView.swift
//  AeroLab
//
//  Created by Pranav on 13/02/2026.
//

import SwiftUI

struct YieldView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 1: Properties & Selection",
            totalScreens: 7,
            currentScreenIndex: 3,
            title: "Limit of Proportionality & Yield Point",
            showCard: true,
            onContinue: {
                path.append("HookesLawView")
            },
            onPrevious: {
                path.removeLast()
            },

        ) {
            Text("""
                Coming back to the metal wire from before, its behaviour changes in stages.
                
                At first, stress is directly proportional to strain. This is where Hooke’s Law applies, and the material behaves predictably. When you double the force the extension doubles, and this point is called the Limit of Proportionality.
                
                Beyond this point the material can still return to its original length when the force is removed, but stress and strain are no longer perfectly proportional. Hooke’s Law can no longer apply, even though the material is still elastic.
                
                The Yield Point, however, is the point where permanent deformation begins. If the force is removed after the yield point, the material will not return to its original length, and this is the point where plastic deformation has started.
                
                Aircraft fuselages, wings, and landing gear are all designed so that stresses remain in elastic region under normal operational conditions.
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
        YieldView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
