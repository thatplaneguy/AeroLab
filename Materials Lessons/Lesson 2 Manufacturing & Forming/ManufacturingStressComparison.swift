//
//  ManufacturingStressComparison.swift
//  AeroLab
//
//  Created by Pranav on 14/02/2026.
//

import SwiftUI
import Charts

struct ManufacturingStressComparison: View {

    var height: CGFloat
    @State private var manufacturingLevel: Double = 0.0 // (cast -> forged)

    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"

    var palette: ThemePalette {
        ThemeManager.themes[lessonThemeColor]!
    }

    var surface: Color { colorScheme == .dark ? palette.surfaceDark : palette.surfaceLight }
    var textColor: Color { colorScheme == .dark ? palette.textDark : palette.textLight }
    var backgroundColor: Color { colorScheme == .dark ? palette.backgroundDark : palette.backgroundLight }
    var accentColor: Color { colorScheme == .dark ? palette.accentDark : palette.accentLight }

    // MARK: - Manufacturing Profile

    struct ManufacturingProfile {
        var youngsModulus: Double
        var yieldStress: Double
        var hardeningExponent: Double
        var fractureStrain: Double
    }

    var profile: ManufacturingProfile {
        ManufacturingProfile(
            youngsModulus: 200,
            yieldStress: 250 + 70 * manufacturingLevel,
            hardeningExponent: 0.15 + 0.10 * manufacturingLevel,
            fractureStrain: 0.25 - 0.07 * manufacturingLevel
        )
    }

    func stress(strain: Double) -> Double {

        let E = profile.youngsModulus * 1000
        let yieldStrain = profile.yieldStress / E

        if strain <= yieldStrain {
            return E * strain
        } else if strain <= profile.fractureStrain {
            let plasticStrain = strain - yieldStrain
            let referenceStrain = 0.02
            return profile.yieldStress *
            pow(1 + plasticStrain / referenceStrain,
                profile.hardeningExponent)
        } else {
            return 0
        }
    }

    var dataPoints: [(strain: Double, stress: Double)] {
        stride(from: 0.0, through: profile.fractureStrain, by: 0.001)
            .map { strain in
                (strain, stress(strain: strain))
            }
    }

    var body: some View {


        VStack(spacing: 25) {

            Text("Manufacturing Effects on Stress–Strain Behaviour")
                .font(.title2)
                .bold()
                .padding(.top, 9)
                .foregroundColor(textColor)
                .multilineTextAlignment(.center)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity)

            VStack(spacing: 10) {

                Text(manufacturingLevel < 0.5 ? "Process: Cast Steel" : "Process: Forged Steel")
                    .font(.headline)
                    .foregroundColor(textColor)

                Slider(value: $manufacturingLevel, in: 0...1, step: 0.01)
                    .tint(accentColor)

                HStack {
                    Text("Cast")
                    Spacer()
                    Text("Forged")
                }
                .font(.caption)
                .foregroundColor(textColor.opacity(0.7))
            }
            .padding()
            .background(surface.opacity(0.9))
            .cornerRadius(15)

            Chart {
                ForEach(dataPoints, id: \.strain) { point in
                    LineMark(
                        x: .value("Strain", point.strain),
                        y: .value("Stress (MPa)", point.stress)
                    )
                }
                PointMark(
                    x: .value("Yield Strain", profile.yieldStress / (profile.youngsModulus * 1000)),
                    y: .value("Yield Stress", profile.yieldStress)
                )
                .foregroundStyle(accentColor)
                .symbolSize(60)
            }
            .frame(height: 300)
            .chartXAxisLabel("Strain")
            .chartYAxisLabel("Stress (MPa)")
            .foregroundStyle(accentColor)
            .padding()
            .background(surface.opacity(0.9))
            .cornerRadius(15)

            VStack(spacing: 12) {

                propertyRow(
                    name: "Young’s Modulus",
                    value: String(format: "%.1f GPa", profile.youngsModulus)
                )

                propertyRow(
                    name: "Yield Stress",
                    value: String(format: "%.1f MPa", profile.yieldStress)
                )

                propertyRow(
                    name: "Fracture Strain",
                    value: String(format: "%.1f %%", profile.fractureStrain * 100)
                )
            }
            .frame(maxWidth: .infinity)

            Spacer()
        }
        .padding(25)
        .frame(height: height)
        .background(backgroundColor)
        .cornerRadius(25)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
        .padding(15)


    }

    @ViewBuilder
    func propertyRow(name: String, value: String) -> some View {
        HStack {
            Text(name)
                .foregroundColor(textColor)

            Spacer()

            Text(value)
                .bold()
                .foregroundColor(accentColor)
        }
        .padding()
        .background(surface.opacity(0.9))
        .cornerRadius(12)
    }
}

#Preview {
    ManufacturingStressComparison(height: 750)
}
