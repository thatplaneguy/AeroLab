//
//  ProcessSelectionView.swift
//  AeroLab
//
//  Created by Pranav on 14/02/2026.
//

import SwiftUI

struct ProcessSelectionView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager
    
    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Manufacturing & Forming",
            totalScreens: 8,
            currentScreenIndex: 5,
            title: "Choosing Processes",
            showCard: true,
            onContinue: {
                path.append("CostView")
            },
            onPrevious: {
                path.removeLast()
            },
            
        ) {
            Text("""
                We know that the properties of a material directly limit its use-cases and which processes can be used on it.
                
                Ductile Materials can undergo plastic deformation, such as rolling or forging.
                Brittle Materials can be used for casting or poweder processing
                Thermoplastics (a type of polymer) soften when heated, making them a good candidate for injection molding.
                Composites require layered or mold-based processes due to their anisotropic structure.
                The process much match how the material responds to stress and temperature.
                
                Geometry and design complexity can also influence process selection.    
                Simple cross-sections can be made through extrusion or rolling.
                Thin-walled parts can be made through sheet forming.
                Complex internal features can be made through casting or additive manufacturing.
                High structural integrity requirements can be made through forging.
                
                The more complex the geometry, the more specialised the manufacturing method must be.
                
                Manufacturing Processes can also be influenced based off of output requirements.
                Low-volume production could be done through flexible processes, such as CNC machining or additive manufacturing.
                Medium-volume production could be done through casting or forming.
                High-volume production could be done through automated molding systems.
                
                For high precision requirements, secondary operations may also be needed.
                
                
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
        ProcessSelectionView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
