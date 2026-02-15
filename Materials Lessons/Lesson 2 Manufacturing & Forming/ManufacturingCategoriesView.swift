//
//  ManufacturingCategoriesView.swift
//  AeroLab
//
//  Created by Pranav on 14/02/2026.
//

import SwiftUI

struct ManufacturingCategoriesView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Manufacturing & Forming",
            totalScreens: 8,
            currentScreenIndex: 3,
            title: "Manufacturing Categories",
            showCard: true,
            onContinue: {
                path.append("PropertiesView")
            },
            onPrevious: {
                path.removeLast()
            },
            
        ) {
            Text("""
                There are a few major classes of manufacturing. The first one is Casting. Material is melted and then poured into a mould to solidify.
                
                Casting can be used for:
                \t- Engine blocks
                \t- Turbine Housings
                \t- Complex Brackets
                
                However, has some key effects:
                \t- Random grain orientation
                \t- Pores may appear
                \t- Lower strength than forged equivalents
                
                Forming is when material is reshaped without melting it. This involves forging, rolling, extrusion, and drawing. It causes plastic deformation and lengthens the grains.
                
                Forming can be used for:
                \t- Structural or Load Bearing beams
                \t- Aircraft spars
                \t- Crankshafts
                
                However, has some key effects:
                \t- Increased yield strength
                \t- Aligns grains
                
                Machining is when material is removed to achieve final shape. This can be done through CAD/CAM or cutting tools.
                
                Machining can be used for:
                \t- Shafts
                \t- Precision or Low-Tolerance fittings
                \t- Aerospace components
                
                Additive Manufacturing is when material is deposited layer by layer. This involves localised bonding and melting. This could be done through 3D printing, for example.
                
                Additive Manufacturing is used for:
                \t- Lightweight parts
                \t- Prototyping
                \t- Custom components
                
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
        ManufacturingCategoriesView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
