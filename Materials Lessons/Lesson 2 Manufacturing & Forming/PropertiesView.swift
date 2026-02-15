//
//  PropertiesView.swift
//  AeroLab
//
//  Created by Pranav on 14/02/2026.
//

import SwiftUI

struct PropertiesView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Manufacturing & Forming",
            totalScreens: 8,
            currentScreenIndex: 4,
            title: "Properties of Materials",
            showCard: true,
            onContinue: {
                path.append("ProcessSelectionView")
            },
            onPrevious: {
                path.removeLast()
            },

        ) {
            Text("""
                During the manufacturing process, materials must survive forces during processing, assembly, and final use. Properties can be split up into distinct categories.
                
                Mechanical Properties:
                
                Yield Strength is the point at which permanent deformation begins.
                Ultimate Tensile Strength is the maximum stress before fracture.
                
                If the yield strength is too low, parts can permanently deform. Conversely, if the yield strength is too high, parts can be extremely hard to machine and form. 
                
                Ductility is how much a material can be drawn out (eg into wires). A metal with a high ductility is copper. Materials with low ductility have a high risk of fracturing, such as ceramics. Manufacturers must balance strength, weight, feasibility and cost.
                
                Thermal Properties:
                
                Thermal Properties affect casting, welding, heat treetment, and operating temperature limits.
                
                Thermal Conductivity is how well a material allows heat to pass through it (or conduct).
                Materials with high conductivity (generally most metals), are good heat sinks, whilst metals with low conductivity (often called thermal insulators), are good for insulating heat.
                
                Electrical Properties:
                
                When manufacturing electronics, there are 3 types of materials:
                - Conductors
                - Semiconductors
                - Insulators
                
                Conductors, such as copper, can be used for wires or connectors for cables. Gold is typically used as a connector in high-end cables.
                
                Semiconductors, such as silicon, can be used in components like transistors to control conductivity.
                
                Insulators, like polymers, have high resisitivity and can be used as insulation (eg for wires). 
                
                The material used determines the energy efficiency, heat generated, and safety.
                
                Chemical & Environemntal Properties:
                
                Real-world products face moisture, oxygen, chemicals, and UV radiation. Manufacturers may apply coatings or add protective treatments (such as galvanising) in which a more reactive metal (called the 'sacrifice metal') can be coated onto a less reactive one for protection. Poor chemical resistance leads to a short usable lifespan.
                
                However, as with all industries, there are tradeoffs. No material is perfect and manufacturers must balance strength, weight, cost, performance, durability, and more. There will always be a compromise involved.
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
        PropertiesView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
