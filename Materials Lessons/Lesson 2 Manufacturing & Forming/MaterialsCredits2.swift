//
//  MaterialsCredits2.swift
//  AeroLab
//
//  Created by Pranav on 14/02/2026.
//

import SwiftUI

struct MaterialsCredits2: View {

    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 2: Manufacturing & Forming",
            totalScreens: 8,
            currentScreenIndex: 8,
            title: "Quiz Explanation",
            showCard: true,
            onContinue: { path = NavigationPath() },
            onPrevious: { path.removeLast() }
        ) {

            if progressManager.hasCompletedQuiz(for: "Lesson 2 Manufacturing & Forming")
            {
                Group {

                    Text("This section explains each quiz question in detail and why the correct answer is correct.")
                        .bold()

                    Text("\nQuestion 1 - High-performance steel crankshaft requiring improved fatigue resistance and grain alignment:")
                        .bold()

                    Text("Answer: Closed-die forging. You do not need to know about the process itself but rather the fact that forging refines and aligns the grain structure along the geometry of the component. This grain flow significantly improves fatigue resistance and reduces the chances of cracks.")

                    Text("\nQuestion 2 - Brittle ceramic turbine component with complex geometry:")
                        .bold()

                    Text("Answer: Powder pressing followed by sintering. Ceramics cannot plastically deform because they are brittle and fracture under tensile stress. Therefore they must be shaped in powder form and then thermally bonded during sintering. Rolling, forging, and deep drawing all rely on plastic deformation which ceramics cannot undergo without cracking.")

                    Text("\nQuestion 3 - 500,000 thin-walled plastic housings with precise geometry:")
                        .bold()

                    Text("Answer: Injection molding. Thermoplastics soften when heated and can be injected into molds with high repeatability. The process is ideal for high-volume production and thin-walled parts. CNC machining would be too slow for that scale, sand casting is not suitable for polymers, and manual composite lay-up lacks precision and consistency for this application.")

                    Text("\nQuestion 4 - Aluminium beam with constant cross-section:")
                        .bold()

                    Text("Answer: Extrusion. Extrusion produces a constant cross-sectional profile along its entire length, making it efficient for beams.")
                    
                    Text("\nQuestion 5 - Aerospace bracket requiring tight tolerances at low production volume:")
                        .bold()

                    Text("Answer: CNC machining. Machining provides high accuracy and a respectable surface finish, especially for low-volume production where investment for casting would be unnecessary, and also allows precise control over tolerances required for aerospace components.")

                    Text("\nQuestion 6 - Reduced wall thickness causing deformation during forming:")
                        .bold()

                    Text("Answer: Structural stability during processing. When thickness decreases, stiffness reduces and deformation could occur during forming. This reduces the stability of the structure under high load.")

                    Text("\nCredits: Lesson content made using my own knowledge")
                        .bold()
                }
                .foregroundColor(Color.colorGunMetal)
                .multilineTextAlignment(.leading)
                .lineSpacing(5)
            }
            else
            {
                Text("Please complete the quiz first and ensure you have pressed the 'Complete Quiz' button.")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(Color.colorGunMetal)
                    .multilineTextAlignment(.leading)
                    .lineSpacing(5)
                    .padding(.horizontal, 20)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
}

#Preview {
    NavigationStack {
        MaterialsCredits2(path: .constant(NavigationPath()))
            .environmentObject(ProgressManager.shared)
    }
}
