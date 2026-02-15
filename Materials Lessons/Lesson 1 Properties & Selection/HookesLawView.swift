//
//  HookesLawView.swift
//  AeroLab
//
//  Created by Pranav on 13/02/2026.
//

import SwiftUI

struct HookesLawView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 1: Properties & Selection",
            totalScreens: 7,
            currentScreenIndex: 4,
            title: "Hooke’s Law",
            showCard: true,
            onContinue: {
                path.append("StressStrainSliderView")
            },
            onPrevious: {
                path.removeLast()
            },

        ) {
            Text("""
                Most know about Hooke's Law in springs, that F = ke. This means that the force applied is directly proportional to the extension, and this is valid up until the limit of proportionality.
                
                Beyond this, instead of thinking about force and extension, it is advised to think in terms of stress and strain.
                Since stress is force per unit area, and strain is extension from original length, Hooke's Law becomes:
                \tσ = E ε
                where E is Young's Modulus, σ is stress and ε is strain, and this applies only within the linear elastic region. 
                
                Whilst F = ke depends on geometry, σ = Eε depends on the property of the material, allowing for better comparisons.
                
                We can link k with Young Modulus.
                
                Since E = stress / strain, so σ = E ε:
                
                σ = F / A
                ε = ΔL / l
                so E = (F / A) / (ΔL / L)
                which simplfiies to E = FL / A ΔL
                
                Making F the subject, we get F = (EA / L) * ΔL
                
                Comparing this with Hooke's Law, where F = k e, and e is the extension of the material (so ΔL of the material), this must mean k = (EA / L)
                
                Hence, E gives us the stiffness of the material, whilst k gives us the stiffness of the structure (based off of geometry).
                
                This means that two wires made of the same material can have the same E value but a different k value.
                
                This applies only within the limit of proportionality (for Hooke's Law) and when deformation is elastic, and at a constant temperature.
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
        HookesLawView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
