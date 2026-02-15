//
//  DensityView.swift
//  AeroLab
//
//  Created by Pranav on 13/02/2026.
//

import SwiftUI

struct DensityView: View {
    @ObservedObject var project: Project
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        GeometryReader { geo in
            LessonContainer(
                path: $path,
                projectTitle: project.title,
                totalScreens: 7,
                currentScreenIndex: 1,
                title: "Density In Aerospace",
                showCard: true,
                onContinue: {
                    path.append("YoungModulusView")
                },
                onPrevious: {
                    path.removeLast()
                }
            ) {
                Text("""
                    There are two aircraft with the exact same dimensions and components. One aircraft is made from a carbon-fibre composite, and one aircraft is made from steel. Ignoring physical constraints, which aircraft would theoretically burn more fuel?
                    
                    Density, ρ, is the mass per unit volume:
                    \tρ = m/v
                    It has units kgm⁻³
                    
                    Steel has a density of around 7850 kgm⁻³, and carbon fibre composite has a density of around 1600 kgm⁻³. Would this help us solve the problem from earlier?
                    
                    Since density is the mass per unit volume, two aircraft with the same dimensions and components (hence the same volume), made from materials with different densities will have different masses. Since steel has a density of 7800 kgm⁻³, so a cube of steel with length 1m will weigh 7800kg, the aircraft made of steel will weigh almost 5x more than the aircraft made from carbon composite. This means that the steel aircraft will burn much more fuel than the carbon composite aircraft. 
                    
                    An aircraft made from materials with a lower density will be lighter, and hence require less lift, hence less drag, hence less fuel. 
                    """)
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(Color.colorGunMetal)
                .multilineTextAlignment(.leading)
                .lineSpacing(5)
                .padding(.vertical, 5)



                VStack {
                    ZStack {
                        DensitySlider(
                            height: geo.size.height < 800
                            ? geo.size.height * 0.65
                            : geo.size.height * 0.45
                        )
                        .padding(.vertical)
                        .frame(maxWidth: .infinity)
                    }
                    .frame(height: geo.size.height < 800
                           ? geo.size.height * 0.65
                           : geo.size.height * 0.45)
                }
                .padding(.vertical, 30)
                .padding(.horizontal, -20)

            }
        }
    }
}

#Preview {
    NavigationStack {
        DensityView(
            project: Project(title: "Lesson 1: Properties & Selection", category: "Materials"),
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
