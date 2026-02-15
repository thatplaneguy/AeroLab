//
//  ManufacturingView.swift
//  AeroLab
//
//  Created by Pranav on 14/02/2026.
//

import SwiftUI

struct ManufacturingView: View {
    @ObservedObject var project: Project
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        GeometryReader { geo in
            LessonContainer(
                path: $path,
                projectTitle: project.title,
                totalScreens: 8,
                currentScreenIndex: 1,
                title: "Importance of Manufacturing",
                showCard: true,
                onContinue: {
                    path.append("ComparisonView")
                },
                onPrevious: {
                    path.removeLast()
                }
            ) {
                Text("""
                    A common misconception is that a material's properties are fixed. In actuality, we can alter them by processing the material. In materials science, processing alters the structure, which alters the properties, which alters the performance.
                    Microstructure is the arrangement, shape, and distribution of grains, phases, and defects in a material, and defines essential properties such as strength and corrosion resistance.
                    
                    For example, in metals:
                    - Cast steel has a random grain structure and can have many pores.
                    - Forged steel has aligned grains and reduced voids, which leads to a higher yield strength and toughness.
                    
                    In terms of stress and strain, the yield stress, ductility, and toughness change.
                    
                    Casting leads to:
                    - Lower yield strength
                    - Larger plastic region
                    - Possible early fracture (due to defects)
                    
                    Forging or Cold Working leads to:
                    - Higher yield strength
                    - Reduced ductility
                    - Steeper strain hardening
                    
                    We can then process materials to align grains or fibres. Forming processes such as rolling or extrusion align grains, and composites align fibres.
                    
                    This means:
                    - Strength depends on the loading direction
                    - Young Modulus can vary based off of orientation
                    - Failure mode changes
                    
                    For example, in Carbon Fibre, when we load parallel to the fibres, there is a high modulus, however when we load perpendicular, there is a much lower stiffness. 
                    
                    """)
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(Color.colorGunMetal)
                .multilineTextAlignment(.leading)
                .lineSpacing(5)
                .padding(.vertical, 5)
                
            }
        }
    }
}

#Preview {
    NavigationStack {
        ManufacturingView(
            project: Project(title: "Lesson 2: Manufacturing & Forming", category: "Materials"),
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
