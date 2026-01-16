//
//  GraphCustomizationView.swift
//  AeroLab
//
//  Created by Pranav on 26/12/2025.
//

import SwiftUI
import Charts

// MARK: - Point Symbol Option
enum PointSymbolOption: String, CaseIterable, Hashable {
    case circle, square, triangle, cross

    var shape: BasicChartSymbolShape {
        switch self {
        case .circle: return .circle
        case .square: return .square
        case .triangle: return .triangle
        case .cross: return .cross
        }
    }

    var icon: String {
        switch self {
        case .circle: return "circle.fill"
        case .square: return "square.fill"
        case .triangle: return "triangle.fill"
        case .cross: return "xmark"
        }
    }

    var description: String {
        switch self {
        case .circle: return "Round markers for smooth data points"
        case .square: return "Square markers for structured layout"
        case .triangle: return "Triangles for directional emphasis"
        case .cross: return "Cross markers for contrast"
        }
    }
}

// MARK: - Graph Customization Model
struct GraphCustomizationModel {
    var pointSymbol: PointSymbolOption = .circle
    var pointColor: Color = Color.colorBlue
    var showErrorBars: Bool = true
    var errorBarColor: Color = Color.colorRose
    var regressionLineColor: Color = Color.colorSage
    var showRegressionLine: Bool = true
    var saveGraph: Bool = false
}

// MARK: - Graph Customization View
struct GraphCustomizationView: View {

    let experimentData: ExperimentData
    let onCustomizationComplete: (GraphCustomizationModel) -> Void

    @State private var customization = GraphCustomizationModel()

    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"

    private var palette: ThemePalette { ThemeManager.themes[lessonThemeColor]! }
    private var accentColor: Color { colorScheme == .dark ? palette.accentDark : palette.accentLight }
    private var cardColor: Color { colorScheme == .dark ? palette.cardDark : palette.cardLight }
    private var backgroundColor: Color { colorScheme == .dark ? palette.backgroundDark : palette.backgroundLight }
    
    @State private var currentPage: Int = 0
    @State private var swipeProgress: CGFloat = 0
    @State private var pageHeights: [Int: CGFloat] = [:]

    private let totalPages: Int = 5
    private let scale: CGFloat = 0.96

    var body: some View {
        GeometryReader { geo in
            VStack {
                VStack(spacing: 16) {

                    TabView(selection: $currentPage) {

                        // MARK: Marker Symbol
                        CustomCard(
                            title: "Marker Symbol",
                            description: customization.pointSymbol.description,
                            icon: "pencil.tip"
                        ) {
                            Picker("", selection: $customization.pointSymbol) {
                                ForEach(PointSymbolOption.allCases, id: \.self) { option in
                                    Label(option.rawValue.capitalized, systemImage: option.icon)
                                        .tag(option)
                                }
                            }
                            .pickerStyle(.menu)
                            .foregroundStyle(accentColor)
                        }
                        .tag(0)
                        .readHeight { pageHeights[0] = $0 }
                        .padding(.horizontal, 10)

                        // MARK: Point Color
                        CustomCard(
                            title: "Point Color",
                            description: "Choose the color used for data points",
                            icon: "paintpalette"
                        ) {
                            ColorPicker("", selection: $customization.pointColor, supportsOpacity: false)
                                .labelsHidden()
                        }
                        .tag(1)
                        .readHeight { pageHeights[1] = $0 }
                        .padding(.horizontal, 10)

                        // MARK: Error Bars
                        VStack(spacing: 16) {

                            CustomCard(
                                title: "Show Error Bars",
                                description: "Toggle error bars to display data variance",
                                icon: "chart.xyaxis.line"
                            ) {
                                SwiftUI.Toggle(
                                    "",
                                    isOn: Binding(
                                        get: { customization.showErrorBars },
                                        set: { newValue in
                                            withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) {
                                                customization.showErrorBars = newValue
                                            }
                                        }
                                    )
                                )
                                .labelsHidden()
                                .toggleStyle(SwitchToggleStyle(tint: accentColor))
                            }

                            if customization.showErrorBars {
                                CustomCard(
                                    title: "Error Bar Color",
                                    description: "Choose the color of the error bars",
                                    icon: "paintbrush"
                                ) {
                                    ColorPicker(
                                        "",
                                        selection: $customization.errorBarColor,
                                        supportsOpacity: false
                                    )
                                    .labelsHidden()
                                }
                                .transition(
                                    .asymmetric(
                                        insertion: .move(edge: .trailing).combined(with: .opacity),
                                        removal: .opacity
                                    )
                                )
                            }
                        }
                        .id(customization.showErrorBars)
                        .tag(2)
                        .readHeight { pageHeights[2] = $0 }
                        .padding(.horizontal, 10)

                        // MARK: Regression Line
                        VStack(spacing: 16) {

                            CustomCard(
                                title: "Show Regression Line",
                                description: "Toggle to overlay a best-fit regression line. This regression-line will be computed in real-time along with the data points",
                                icon: "line.diagonal"
                            ) {
                                SwiftUI.Toggle(
                                    "",
                                    isOn: Binding(
                                        get: { customization.showRegressionLine },
                                        set: { newValue in
                                            withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) {
                                                customization.showRegressionLine = newValue
                                            }
                                        }
                                    )
                                )
                                .labelsHidden()
                                .toggleStyle(SwitchToggleStyle(tint: accentColor))
                            }

                            if customization.showRegressionLine {
                                CustomCard(
                                    title: "Regression Color",
                                    description: "Choose the color of the regression line",
                                    icon: "scribble.variable"
                                ) {
                                    ColorPicker(
                                        "",
                                        selection: $customization.regressionLineColor,
                                        supportsOpacity: false
                                    )
                                    .labelsHidden()
                                }
                                .transition(
                                    .asymmetric(
                                        insertion: .move(edge: .trailing).combined(with: .opacity),
                                        removal: .opacity
                                    )
                                )
                            }
                        }
                        .id(customization.showRegressionLine)
                        .tag(3)
                        .readHeight { pageHeights[3] = $0 }
                        .padding(.horizontal, 10)

                        // MARK: Save Graph
                        VStack(spacing: 16) {

                            // MARK: - Regression Line Type (Manual Only)
                            if experimentData.source == .manual {
                                CustomCard(
                                    title: "Regression Line Type",
                                    description: "Choose the regression line you'd like to use. You can change this value by returning back here later.",
                                    icon: "square.and.arrow.down"
                                ) {
                                    Picker("Line Type", selection: Binding(
                                        get: {
                                            ProgressManager.shared.manualExperiments.last!.regressionType
                                        },
                                        set: { newType in
                                            ProgressManager.shared.manualExperiments[ProgressManager.shared.manualExperiments.count - 1].regressionType = newType
                                        }
                                    )) {
                                        Text("Linear").tag(RegressionType.linear)
                                        Text("Parabolic").tag(RegressionType.parabolic)
                                        Text("Sinusoidal").tag(RegressionType.sinusoidal)
                                    }
                                    .pickerStyle(.menu)
                                    .foregroundStyle(accentColor)
                                }
                                .transition(.opacity.combined(with: .slide))
                            }
                            else
                            {
                                CustomCard(title: "Confirm Settings", description: "Click the launch button to start. Camera permission is necessary to proceed.", icon: "arkit") {}
                                    .transition(.opacity.combined(with: .slide))
                            }

                            Button {
                                ProgressManager.shared.generatedGraphSettings[experimentData.id] = customization
                                onCustomizationComplete(customization)
                            } label: {
                                Text("Launch in AR")
                                    .font(.headline.bold())
                                    .frame(maxWidth: .infinity, minHeight: 50)
                                    .background(
                                        LinearGradient(
                                            colors: [accentColor.opacity(0.85), accentColor],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .foregroundColor(.white)
                                    .cornerRadius(18)
                                    .shadow(color: accentColor.opacity(0.35), radius: 10, x: 0, y: 6)
                            }
                        }
                        .tag(4)
                        .readHeight { pageHeights[4] = $0 }
                        .padding(.horizontal, 10)
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))
                    .frame(height: interpolatedHeight)
                    .gesture(
                        DragGesture()
                            .onChanged { swipeProgress = -$0.translation.width / geo.size.width }
                            .onEnded { _ in swipeProgress = 0 }
                    )

                    // MARK: Page Dots
                    HStack(spacing: 6) {
                        ForEach(0..<totalPages, id: \.self) { index in
                            Circle()
                                .fill(accentColor)
                                .frame(width: 8, height: 8)
                                .scaleEffect(dotScale(index))
                                .opacity(dotOpacity(index))
                                .animation(.spring(response: 0.45, dampingFraction: 0.75), value: currentPage)
                        }
                    }
                    .padding(.bottom, 16)
                }
                .padding(EdgeInsets(top: 4, leading: 4, bottom: 16, trailing: 4))
                .background(cardColor)
                .cornerRadius(24)
                .shadow(color: .black.opacity(0.12), radius: 12, x: 0, y: 8)
                .scaleEffect(scale)
                .animation(.spring(response: 0.45, dampingFraction: 0.85), value: interpolatedHeight)
            }
            .padding()
        }
    }

    // MARK: Height Interpolation
    private var interpolatedHeight: CGFloat {
        let current = pageHeights[currentPage] ?? 300
        let nextIndex = currentPage + (swipeProgress > 0 ? 1 : -1)
        let next = pageHeights[nextIndex] ?? current
        let t = min(max(abs(swipeProgress), 0), 1)
        return current + (next - current) * t + 20
    }

    private func dotScale(_ index: Int) -> CGFloat {
        max(0.9, 1.25 - abs(CGFloat(index - currentPage) - swipeProgress) * 0.35)
    }

    private func dotOpacity(_ index: Int) -> Double {
        Double(max(0.35, 1 - abs(CGFloat(index - currentPage) - swipeProgress) * 0.55))
    }
}

// MARK: - Custom Card
struct CustomCard<Content: View>: View {

    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"

    private var palette: ThemePalette { ThemeManager.themes[lessonThemeColor]! }
    private var backgroundColor: Color { colorScheme == .dark ? palette.backgroundDark : palette.backgroundLight }
    
    let title: String
    let description: String
    let icon: String
    let content: Content

    init(title: String, description: String, icon: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.description = description
        self.icon = icon
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Label(title, systemImage: icon)
                    .font(.headline.weight(.medium))
                Spacer()
            }

            Text(description)
                .font(.caption)
                .foregroundColor(.secondary)

            content
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(backgroundColor)
                .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 4)
        )
    }
}

// MARK: - Preview
#Preview("Graph Customization") {
    let scenario = SampleScenario.allCases.randomElement()!
    let sampleData = SampleDataGenerator.generate(scenario: scenario)

    GraphCustomizationView(
        experimentData: sampleData,
        onCustomizationComplete: { print($0) }
    )
}
