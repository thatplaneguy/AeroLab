//
//  MaterialsCredits1.swift
//  AeroLab
//
//  Created by Pranav on 14/02/2026.
//

import SwiftUI

struct MaterialsCredits1: View {

    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 1: Properties & Selection",
            totalScreens: 7,
            currentScreenIndex: 7,
            title: "Quiz Explanation",
            showCard: true,
            onContinue: { path = NavigationPath() },
            onPrevious: { path.removeLast() }
        ) {

            if progressManager.hasCompletedQuiz(for: "Lesson 1 Properties & Selection")
            {
                Group {

                    Text("This section explains each quiz question in detail and why the correct answer is correct.")
                        .bold()

                    Text("\nQuestion 1 - A wing of fixed volume is manufactured from two candidate materials. Both satisfy strength requirements. Which property most directly determines fuel efficiency?")
                        .bold()

                    Text("Answer: Density. For a fixed volume mass is equal to density multiplied by volume. Increased mass increases weight, requiring more lift and therefore more fuel. Since strength is already adequate, density becomes the main factor affecting fuel efficiency.")

                    Text("\nQuestion 2 - For a linear elastic material in tension, the gradient of the stress–strain graph represents:")
                        .bold()

                    Text("Answer: Young’s modulus. The slope of the linear region of a stress–strain graph defines stiffness. A steeper gradient means higher stiffness and less strain for a given stress.")

                    Text("\nQuestion 3 - If two materials experience identical stress but one exhibits double the strain, what can be concluded?")
                        .bold()

                    Text("Answer: It has half the Young’s modulus. From Hooke’s Law we know that stress equals Young’s modulus multiplied by strain. If stress is constant and strain doubles then Young’s modulus must halve.")

                    Text("\nQuestion 4 - A polymer shows a curved stress-strain graph while steel shows a straight line. We can conclude that: ")
                        .bold()

                    Text("Answer: The polymer is non-linear elastic within that range. A curved graph shows that stress is not proportional to strain. Steel obeys Hooke’s Law in its elastic region, while many polymers show non-linear elastic behaviour.")

                    Text("\nQuestion 5 - A wing built from steel instead of carbon fibre has three times the mass for the same volume. The most immediate aerodynamic consequence is:")
                        .bold()

                    Text("Answer: Increased required lift. Lift must equal weight in steady flight. Increasing mass increases weight, meaning the aircraft must generate more lift, which increases drag and fuel consumption.")

                    Text("\nQuestion 6 - Which material index is most appropriate when selecting a material for minimum mass under bending stiffness constraints?")
                        .bold()

                    Text("Answer: High Young’s modulus to density ratio. When stiffness must be maintained while minimising mass, materials with high stiffness relative to their weight are most efficient structurally.")

                    Text("\nQuestion 7 - Under identical force and cross-sectional area, which material produces the smallest extension?")
                        .bold()

                    Text("Answer: The one with the highest Young’s modulus. Extension is inversely dependent on Young’s modulus. A stiffer material resists deformation more strongly under the same load applied.")

                    Text("\nQuestion 8 - If applied force doubles and the material remains within the elastic region, strain will:")
                        .bold()

                    Text("Answer: Double. Within the elastic region, stress is proportional to strain. Since stress is proportional to force, doubling force doubles stress and therefore doubles strain.")

                    Text("\nQuestion 9 - Why is aluminium often preferred over steel in aircraft structures despite lower stiffness?")
                        .bold()

                    Text("Answer: It has a significantly lower density which improves structural efficiency. Although aluminium is less stiff than steel its lower density reduces mass, hence improving overall aircraft efficiency.")

                    Text("\nQuestion 10 - During material selection for an aircraft wing, all suitable materials have the same strength. Which factor then becomes the dominant driver?")
                        .bold()

                    Text("Answer: Mass minimisation while maintaining stiffness. Once strength requirements are met, we optimise for structural efficiency — achieving required stiffness with minimum weight.")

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
        MaterialsCredits1(path: .constant(NavigationPath()))
            .environmentObject(ProgressManager.shared)
    }
}
