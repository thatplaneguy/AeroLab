//
//  DensitySlider.swift
//  AeroLab
//
//  Created by Pranav on 13/02/2026.
//

import SwiftUI

struct DensitySlider: View {

    var height: CGFloat

    @State private var wingVolume: Double = 5.0

    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"

    var palette: ThemePalette {
        ThemeManager.themes[lessonThemeColor]!
    }

    var surface: Color { colorScheme == .dark ? palette.surfaceDark : palette.surfaceLight }
    var textColor: Color { colorScheme == .dark ? palette.textDark : palette.textLight }
    var backgroundColor: Color { colorScheme == .dark ? palette.backgroundDark : palette.backgroundLight }
    var accentColor: Color { colorScheme == .dark ? palette.accentDark : palette.accentLight }

    let steelDensity = 7850.0
    let aluminiumDensity = 2700.0
    let compositeDensity = 1600.0

    var steelMass: Double { wingVolume * steelDensity }
    var aluminiumMass: Double { wingVolume * aluminiumDensity }
    var compositeMass: Double { wingVolume * compositeDensity }
    var steelPenalty: Double { steelMass / compositeMass }
    var aluminiumPenalty: Double { aluminiumMass / compositeMass }

    var body: some View {
        VStack(spacing: 25) {

            Text("Density & Mass Comparison")
                .font(.title2)
                .bold()
                .padding(.top, 9)
                .foregroundColor(textColor)
                .multilineTextAlignment(.center)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity)

            VStack(spacing: 10) {
                Text("Wing Volume: \(wingVolume, specifier: "%.1f") m³")
                    .font(.headline)
                    .foregroundColor(textColor)

                Slider(value: $wingVolume, in: 1...20, step: 0.5)
                    .tint(accentColor)
            }
            .padding()
            .background(surface.opacity(0.9))
            .cornerRadius(15)

            VStack(spacing: 15) {
                materialRow(name: "Steel",
                            mass: steelMass,
                            penalty: steelPenalty)

                materialRow(name: "Aluminium",
                            mass: aluminiumMass,
                            penalty: aluminiumPenalty)

                materialRow(name: "Carbon Fibre",
                            mass: compositeMass,
                            penalty: 1.0)
            }
            .lineLimit(nil)
            .fixedSize(horizontal: false, vertical: true)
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
    func materialRow(name: String, mass: Double, penalty: Double) -> some View {
        VStack(spacing: 6) {
            HStack {
                Text(name)
                    .bold()
                    .foregroundColor(textColor)
                    .lineLimit(nil)
                    .layoutPriority(1)
                    .multilineTextAlignment(.leading)

                Spacer()

                Text("\(mass, specifier: "%.0f") kg")
                    .bold()
                    .foregroundColor(accentColor)
                    .multilineTextAlignment(.trailing)
            }
            .frame(maxWidth: .infinity)

            HStack {
                Text("Fuel Penalty:")
                    .font(.caption)
                    .foregroundColor(textColor.opacity(0.8))

                Spacer()

                Text("\(penalty, specifier: "%.2f") × Carbon Fibre (Baseline)")
                    .font(.caption)
                    .bold()
                    .foregroundColor(accentColor)
                    .lineLimit(nil)
                    .multilineTextAlignment(.trailing)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity)
        }
        .padding()
        .background(surface.opacity(0.9))
        .cornerRadius(12)
    }
}

#Preview {
    DensitySlider(height: 700)
}
