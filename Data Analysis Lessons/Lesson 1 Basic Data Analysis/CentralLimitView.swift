//
//  CentralLimitView.swift
//  AeroLab
//
//  Created by Pranav on 24/12/2025.
//

import SwiftUI

struct CentralLimitView: View {
    @State private var showCombined = false
    @Namespace private var animationNamespace
    var graphHeight: CGFloat = 700
    
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"
    
    var palette: ThemePalette {
        ThemeManager.themes[lessonThemeColor]!
    }

    var surface: Color { colorScheme == .dark ? palette.surfaceDark : palette.surfaceLight }
    var textColor: Color { colorScheme == .dark ? palette.textDark : palette.textLight }
    var backgroundColor: Color { colorScheme == .dark ? palette.backgroundDark : palette.backgroundLight }
    var accentColor: Color { colorScheme == .dark ? palette.accentDark : palette.accentLight }

    let uniformData = (0..<1000).map { _ in Double.random(in: 0...10) }
    let exponentialData = (0..<1000).map { _ in -log(Double.random(in: 0.01...1)) * 5 }
    let binomialData = (0..<1000).map { _ in Double(Int.random(in: 0...10)) }
    let triangularData = (0..<1000).map { _ in Double.random(in: 0...5) + Double.random(in: 0...5) }

    var body: some View {
        VStack(spacing: 20) {
            Text("Central Limit Theorem")
                .font(.title2)
                .bold()
                .foregroundColor(textColor)
                .padding(.bottom, 10)
                .lineLimit(nil)
                .multilineTextAlignment(.center)
            
            if showCombined {
                VStack(spacing: 10) {
                    HistogramView(data: combinedMeans(), bins: 30, surface: surface)
                        .matchedGeometryEffect(id: "histogram", in: animationNamespace)
                        .frame(height: graphHeight / 3)
                        .cornerRadius(6)
                    
                    Text("Combined Means")
                        .font(.caption)
                        .bold()
                        .foregroundColor(textColor)
                        .padding(.top, 5)
                        .lineLimit(nil)
                        .multilineTextAlignment(.center)
                }
                .transition(.opacity.combined(with: .scale))
                .animation(.easeInOut(duration: 1), value: showCombined)
            } else {
                LazyVGrid(columns: [GridItem(), GridItem()], spacing: 20) {
                    graphCell(data: uniformData, label: "Uniform", id: "histogram1")
                    graphCell(data: exponentialData, label: "Exponential", id: "histogram2")
                    graphCell(data: binomialData, label: "Discrete Uniform", id: "histogram3")
                    graphCell(data: triangularData, label: "Triangular", id: "histogram4")
                }
                .padding(.horizontal, 10)
            }
            
            Button(action: {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.8, blendDuration: 0)) {
                    showCombined.toggle()
                }
            }) {
                Text(showCombined ? "Show Individual Distributions" : "Show Combined Means")
                    .font(.headline)
                    .bold()
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(surface.opacity(0.9))
                    .foregroundColor(textColor)
                    .cornerRadius(12)
                    .lineLimit(nil)
                    .multilineTextAlignment(.center)
            }
            .padding(.top, 10)
        }
        .padding(20)
        .background(backgroundColor)           // Entire view background
        .cornerRadius(25)                      // Rounded corners for whole view
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2) // subtle shadow
        .padding(15)                            // outer padding to separate from screen edges
    }

    
    @ViewBuilder
    func graphCell(data: [Double], label: String, id: String) -> some View {
        VStack(spacing: 5) {
            HistogramView(data: data, bins: 20, surface: surface, isDiscrete: true)
                .frame(height: graphHeight / 6)
                .cornerRadius(6)
                .matchedGeometryEffect(id: id, in: animationNamespace)
            
            Text(label)
                .font(.caption)
                .bold()
                .foregroundColor(textColor)
                .padding(.top, 5)
                .lineLimit(nil)                   // allow multiline
                .multilineTextAlignment(.center)
        }
        .padding(5)
    }
    
    func combinedMeans() -> [Double] {
        var means: [Double] = []
        let sampleSize = 30
        for _ in 0..<500 {
            let sample = (0..<sampleSize).map { _ in uniformData.randomElement()! }
            means.append(sample.reduce(0, +) / Double(sampleSize))
        }
        return means
    }
}

// MARK: - Histogram View (animated, no trend line)
struct HistogramView: View {
    let data: [Double]
    let bins: Int
    let surface: Color
    var isDiscrete: Bool = false

    @State private var animatedHeights: [CGFloat] = []

    var body: some View {
        GeometryReader { geometry in
            let minVal = data.min() ?? 0
            let maxVal = data.max() ?? 1
            let binWidth = (maxVal - minVal) / Double(bins)
            let histogram = (0..<bins).map { i in
                data.filter { Double(i) * binWidth + minVal <= $0 && $0 < Double(i + 1) * binWidth + minVal }.count
            }
            let maxCount = histogram.max() ?? 1

            HStack(alignment: .bottom, spacing: isDiscrete ? 4 : 2) {
                ForEach(0..<bins, id: \.self) { i in
                    RoundedRectangle(cornerRadius: 3)
                        .fill(surface)
                        .frame(height: animatedHeights.count > i ? animatedHeights[i] : 0)
                }
            }
            .onAppear {
                animatedHeights = Array(repeating: 0, count: bins)
                for i in 0..<bins {
                    withAnimation(.easeOut(duration: 1.2).delay(Double(i) * 0.01)) {
                        animatedHeights[i] = CGFloat(histogram[i]) / CGFloat(maxCount) * geometry.size.height
                    }
                }
            }
        }
    }
}

// Animated wrapper for combined histogram
struct AnimatedHistogramView: View {
    let data: [Double]
    let bins: Int
    let surface: Color
    var isDiscrete: Bool = false

    var body: some View {
        HistogramView(data: data, bins: bins, surface: surface, isDiscrete: isDiscrete)
    }
}

#Preview {
    CentralLimitView(graphHeight: 700)
}
