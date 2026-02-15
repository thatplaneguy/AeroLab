//
//  StressStrainSliderView.swift
//  AeroLab
//
//  Created by Pranav on 13/02/2026.
//

import SwiftUI

struct StressStrainSliderView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    @State private var appliedForce: Double = 500.0
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"

    let wireLength = 1.0
    let wireArea = 0.0005

    struct Material {
        let name: String
        let youngModulus: Double
        let color: Color
        let isElastic: Bool
    }

    var palette: ThemePalette { ThemeManager.themes[lessonThemeColor]! }
    var surface: Color { colorScheme == .dark ? palette.surfaceDark : palette.surfaceLight }
    var textColor: Color { colorScheme == .dark ? palette.textDark : palette.textLight }
    var backgroundColor: Color { colorScheme == .dark ? palette.backgroundDark : palette.backgroundLight }
    var accentColor: Color { colorScheme == .dark ? palette.accentDark : palette.accentLight }

    let materials = [
        Material(name: "Steel", youngModulus: 2e11, color: .red, isElastic: true),
        Material(name: "Aluminium", youngModulus: 7e10, color: .orange, isElastic: true),
        Material(name: "Carbon Fibre", youngModulus: 1.5e11, color: .green, isElastic: true),
        Material(name: "Polymer", youngModulus: 5e7, color: .purple, isElastic: false)
    ]

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Lesson 1: Properties & Selection",
            totalScreens: 7,
            currentScreenIndex: 5,
            title: "Stress, Strain & Young's Modulus",
            showCard: true,
            onContinue: { path.append("MaterialsQuiz1") },
            onPrevious: { path.removeLast() }
        ) {
            VStack(spacing: 20) {
                Text("You can adjust the applied force on 4 materials to see the effects on stress, strain, and extension.")
                    .font(.subheadline)
                    .foregroundColor(textColor)
                    .multilineTextAlignment(.center)

                Slider(value: $appliedForce, in: 0...2000, step: 10)
                    .tint(accentColor)

                Text("Applied Force: \(appliedForce, specifier: "%.0f") N")
                    .bold()
                    .foregroundColor(textColor)

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                    ForEach(materials, id: \.name) { material in
                        let stress = appliedForce / wireArea
                        let strain = stress / material.youngModulus
                        let extensionLength = strain * wireLength

                        VStack(spacing: 10) {
                            Text(material.name)
                                .bold()
                                .foregroundColor(material.color)
                                .font(.headline)

                            VStack(alignment: .leading, spacing: 5) {
                                Text("Stress: \(stress / 1e6, specifier: "%.1f") MPa")
                                Text("Strain: \(strain * 100, specifier: "%.2f") %")
                                Text("Extension: \(extensionLength * 1000, specifier: "%.2f") mm")
                            }
                            .font(.subheadline)
                            .foregroundColor(textColor)

                            StressStrainGraphView(
                                material: material,
                                appliedForce: appliedForce,
                                wireArea: wireArea,
                                wireLength: wireLength,
                                surface: surface
                            )
                            .frame(height: 120)
                            .padding(5)
                            .background(surface.opacity(0.1))
                            .cornerRadius(8)
                        }
                        .padding()
                        .background(backgroundColor)
                        .cornerRadius(12)
                        .shadow(color: Color.black.opacity(0.05), radius: 3, x: 0, y: 2)
                    }
                }
            }
            .padding()
        }
    }
}

struct StressStrainGraphView: View {
    let material: StressStrainSliderView.Material
    let appliedForce: Double
    let wireArea: Double
    let wireLength: Double
    let surface: Color

    var body: some View {
        GeometryReader { geo in
            let currentStress = appliedForce / wireArea
            let currentStrain = currentStress / material.youngModulus
            let maxStrain = material.isElastic ? max(0.01, currentStrain * 1.5) : max(0.05, currentStrain * 1.5)
            let maxStress = material.isElastic ? material.youngModulus * maxStrain : currentStress * 1.5
            let plotMaxStress = material.isElastic ? max(currentStress, 1e5) : maxStress
            let plotMaxStrain = material.isElastic ? max(currentStrain, 0.001) : maxStrain

            let steps = 100

            ZStack {

                Path { path in
                    path.move(to: CGPoint(x: 0, y: geo.size.height))
                    path.addLine(to: CGPoint(x: geo.size.width, y: geo.size.height))
                    path.move(to: CGPoint(x: 0, y: geo.size.height))
                    path.addLine(to: CGPoint(x: 0, y: 0))
                }
                .stroke(Color.gray.opacity(0.6), lineWidth: 1)

                VStack {
                    Text("Stress (MPa)").font(.caption2).foregroundColor(.gray)
                    Spacer()
                }
                .padding(.leading, 2)
                .frame(maxWidth: .infinity, alignment: .leading)

                HStack {
                    Spacer()
                    Text("Strain (%)").font(.caption2).foregroundColor(.gray)
                        .padding(.bottom, 2)
                }
                .frame(maxHeight: .infinity, alignment: .bottom)

                Path { path in
                    for i in 0...steps {
                        let fraction = Double(i) / Double(steps)
                        let stressValue: Double
                        if material.isElastic {
                            stressValue = fraction * currentStress
                        } else {
                            stressValue = pow(fraction, 0.5) * currentStress
                        }

                        let strainValue: Double
                        if material.isElastic {
                            strainValue = stressValue / material.youngModulus
                        } else {
                            strainValue = pow(fraction, 0.5) * (stressValue / material.youngModulus)
                        }

                        let x = geo.size.width * CGFloat(strainValue / plotMaxStrain)
                        let y = geo.size.height - geo.size.height * CGFloat(stressValue / plotMaxStress)

                        if i == 0 { path.move(to: CGPoint(x: x, y: y)) }
                        else { path.addLine(to: CGPoint(x: x, y: y)) }
                    }
                }
                .stroke(material.color, lineWidth: 2)
            }
        }
    }
}

#Preview {
    NavigationStack {
        StressStrainSliderView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
