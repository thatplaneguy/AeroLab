//
//  YoungModulusView.swift
//  AeroLab
//
//  Created by Pranav on 13/02/2026.
//


import SwiftUI

struct YoungModulusView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 1: Properties & Selection",
            totalScreens: 7,
            currentScreenIndex: 2,
            title: "Young's Modulus",
            showCard: true,
            onContinue: {
                path.append("YieldView")
            },
            onPrevious: {
                path.removeLast()
            },

        ) {
            Text("""
                Imagine a 500kg engine hanging from a metal rod. Many people think that when we increase the force (in this case weight (w = mg)), that it would cause more damage.
                
                If you apply 1000N to a thick steel cable, and 1000N to a thin wire, which one would fail first?
                
                The thin wire fails first because it has the smallest cross sectional area.
                
                Stress, σ = F / A
                where F = force applied and A is cross sectional area, and σ is measured in Pascals. The same force applied to a smaller area will induce a larger stress. 
                
                Strain, on the other hand, is how much the cable would actually stretch.
                If we call the original length of the wire L, and the final length (when it extends after we apply a force on it), L + ΔL, and work out the ratio between those two, we get strain.
                
                ε = ΔL / L
                
                There are no units and this is just a ratio, and strain tells you the relative deformation. If the wire had a starin of 0.002, this means the wire stretched by 0.2% of its original length.
                
                For the same stress, not all materials will stretch equally.
                
                Young's Modulus, E is the constant of proportionality between stress and strain in the elastic region.
                
                E = σ​ / ε
                
                A high E value means there is a small strain for a given stress, and conversely a low E value means there is a large strain for the same stress. E essentially measures the stiffness of a material.
                
                This equation works only when deformation is reversibly, and the material can return to its original shape (within yield point). Past the yield point the relationship is no longer linear.
                
                Some typical values:
                Steel has a Young's Modulus of 200GPa, Aluminium 70 GPa and Carbon Fibre can range from 70 - 200GPa (depending on its direction).
                
                Glass has a high E value beacause it is very stiff but brittle at the same time. Conversely, rubber has a low E value because it isn't stiff but can stretch massively whilst returning to its orignal length. 
                
                In the context of aircraft:
                - Wings must be able to flex but not excessively
                - Landing Gear must be able to absorb the impact shock on landing
                - Turbine Blades must resist high stresses under high load and temperature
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
        YoungModulusView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
