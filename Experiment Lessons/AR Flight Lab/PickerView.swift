//
//  PickerView.swift
//  AeroLab
//
//  Created by Pranav on 25/12/2025.
//

import SwiftUI

struct PickerView: View {
    
    let onDataReady: (ExperimentData) -> Void
    
    // MARK: - Theme
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"
    
    private var palette: ThemePalette {
        ThemeManager.themes[lessonThemeColor]!
    }
    
    private var textColor: Color {
        colorScheme == .dark ? palette.textDark : palette.textLight
    }
    
    private var accentColor: Color {
        colorScheme == .dark ? palette.accentDark : palette.accentLight
    }
    
    private var backgroundColor: Color {
        colorScheme == .dark ? palette.backgroundDark : palette.backgroundLight
    }
    
    private var cardColor: Color {
        colorScheme == .dark ? palette.cardDark : palette.cardLight
    }
    
    // MARK: - Selection
    enum DataOption {
        case manual
        case generate
    }
    
    @State private var selectedOption: DataOption? = nil
    
    // MARK: - Manual Paging State
    @State private var currentPage: Int = 0
    @State private var swipeProgress: CGFloat = 0
    @State private var pageHeights: [Int: CGFloat] = [:]
    @State var selectedExperimentIndex = 0
    private let totalPages = 3
    private let scale: CGFloat = 0.96
    
    // MARK: - Body
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                
                
                VStack(spacing: 16) {
                    sourceCard(
                        title: "Use My Own Data",
                        subtitle: "Flight Lab will use results from the complete paper flight experiment",
                        symbol: "pencil.and.outline",
                        option: .manual
                    )
                    
                    sourceCard(
                        title: "Generate Sample Data",
                        subtitle: "Flight Lab will aim to generate realistic experimental values",
                        symbol: "sparkles",
                        option: .generate
                    )
                }
                .padding(.horizontal)
                
                Group {
                    if selectedOption == .manual {
                        manualCard
                            .transition(.opacity.combined(with: .move(edge: .top)))
                    }
                    
                    if selectedOption == .generate {
                        generateCard
                            .transition(.opacity.combined(with: .move(edge: .top)))
                    }
                }
                .animation(
                    .spring(response: 0.5, dampingFraction: 0.85),
                    value: selectedOption
                )
            }
            .padding(.bottom, 60)
        }
    }
    
    // MARK: - Source Card
    private func sourceCard(
        title: String,
        subtitle: String,
        symbol: String,
        option: DataOption
    ) -> some View {
        let selected = selectedOption == option
        
        return HStack(spacing: 14) {
            Image(systemName: symbol)
                .font(.title2)
                .foregroundColor(accentColor)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline.bold())
                    .foregroundColor(textColor)
                
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(textColor.opacity(0.7))
            }
            
            Spacer()
        }
        .padding()
        .background(cardColor)
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(selected ? accentColor.opacity(0.9) : .clear, lineWidth: 2)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .fill(accentColor.opacity(selected ? 0.06 : 0))
        )
        .shadow(
            color: .black.opacity(selected ? 0.16 : 0.1),
            radius: selected ? 12 : 8,
            x: 0,
            y: selected ? 6 : 4
        )
        .scaleEffect(selected ? 1.025 * scale : scale)
        .onTapGesture {
            withAnimation(.spring(response: 0.45, dampingFraction: 0.8)) {
                selectedOption = option
                currentPage = 0
            }
        }
    }
    
    // MARK: - Manual Card
    private var manualCard: some View {
        // Get all manual experiments sorted by UUID
        let experiments = ProgressManager.shared.manualExperiments

        return VStack(spacing: 4) {
            Text("Manual Experiment Data")
                .font(.headline.bold())
                .foregroundColor(textColor)
                .padding(.horizontal)

            if experiments.isEmpty {
                Text("No paper plane experiments were found. Please complete the experiment.")
                    .font(.subheadline)
                    .foregroundColor(textColor.opacity(0.7))
                    .multilineTextAlignment(.center)
            } else {
                VStack(alignment: .leading, spacing: 8) {
                    // Picker to select experiment
                    Picker("Select Experiment", selection: $selectedExperimentIndex) {
                        ForEach(0..<experiments.count, id: \.self) { index in
                            let exp = experiments[index]
                            Text("\(exp.independent) against \(exp.dependent)")
                                .fontWeight(index == selectedExperimentIndex ? .bold : .regular)
                                .tag(index)
                        }
                    }
                    .pickerStyle(.menu)
                    Divider()
                        .padding(.bottom,3)

                    // Display info for selected experiment
                    let selectedExp = experiments[selectedExperimentIndex]
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Independent Variable: \(selectedExp.independent)")
                            .font(.subheadline)
                            .foregroundColor(textColor.opacity(0.7))
                            .multilineTextAlignment(.center)
                        Text("Dependent Variable: \(selectedExp.dependent)")
                            .font(.subheadline)
                            .foregroundColor(textColor.opacity(0.7))
                            .multilineTextAlignment(.center)
                        Text("Data Points: \(selectedExp.points.count)")
                            .font(.subheadline)
                            .foregroundColor(textColor.opacity(0.7))
                            .multilineTextAlignment(.center)
                    }
                    .padding(.horizontal)
                }
                .padding()
                .cornerRadius(12)

            }

            Button(action: {
                if !experiments.isEmpty {
                    let selectedExp = experiments[selectedExperimentIndex]
                    onDataReady(selectedExp)
                }
            }) {
                Text("Confirm Selection")
            }
            .cardButton(accentColor)
            .disabled(experiments.isEmpty) // grey out if no experiments
            .opacity(experiments.isEmpty ? 0.5 : 1.0)
        }
        .padding(.vertical, 22)
        .padding(.horizontal, 16)
        .background(cardColor)
        .cornerRadius(22)
        .shadow(color: .black.opacity(0.14), radius: 12, x: 0, y: 6)
        .padding(.horizontal, 12)
        .scaleEffect(scale)
    }


    
    // MARK: - Height Interpolation
    private var interpolatedHeight: CGFloat {
        let current = pageHeights[currentPage] ?? 300
        let nextIndex = currentPage + (swipeProgress > 0 ? 1 : -1)
        let next = pageHeights[nextIndex] ?? current
        
        let t = min(max(abs(swipeProgress), 0), 1)
        return current + (next - current) * t
    }
    
    // MARK: - Page
    private func page(
        title: String,
        options: [String],
        isLast: Bool
    ) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(title)
                .font(.headline.bold())
                .foregroundColor(textColor)
            
            VStack(spacing: 12) {
                ForEach(options.indices, id: \.self) { idx in
                    if isLast {
                        FocusableField(
                            placeholder: options[idx],
                            background: backgroundColor,
                            accent: accentColor
                        )
                    } else {
                        Toggle(option: options[idx], background: backgroundColor, accent: accentColor)
                    }
                }
            }
            
            if isLast {
                Button("Confirm Selection") { }
                    .cardButton(accentColor)
            }
        }
    }
    
    // MARK: - Generate Card
    private var generateCard: some View {
        VStack(spacing: 14) {
            Text("Generate Sample Data")
                .font(.headline.bold())
                .foregroundColor(textColor)
            
            Text("A random realistic data set will be generated based on a random flight scenario.")
                .font(.subheadline)
                .foregroundColor(textColor.opacity(0.7))
                .multilineTextAlignment(.center)
            
            Button("Confirm Selection") {
                let scenario = SampleScenario.allCases.randomElement()!
                let data = SampleDataGenerator.generate(scenario: scenario)
                onDataReady(data)
            }
            .cardButton(accentColor)
        }
        .padding()
        .background(cardColor)
        .cornerRadius(22)
        .shadow(color: .black.opacity(0.14), radius: 12, x: 0, y: 6)
        .padding(.horizontal, 12)
        .scaleEffect(scale)
    }
    
    // MARK: - Dot Helpers
    private func dotScale(_ index: Int) -> CGFloat {
        let position = CGFloat(index - currentPage)
        let influence = abs(position - swipeProgress)
        return max(0.9, 1.25 - influence * 0.35)
    }
    
    private func dotOpacity(_ index: Int) -> Double {
        let position = CGFloat(index - currentPage)
        let influence = abs(position - swipeProgress)
        return Double(max(0.35, 1 - influence * 0.55))
    }
}

// MARK: - Focusable Field
struct FocusableField: View {
    @State private var text = ""
    @FocusState private var focused: Bool
    
    let placeholder: String
    let background: Color
    let accent: Color
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"
    
    private var textColor: Color {
        let palette = ThemeManager.themes[lessonThemeColor]!
        return colorScheme == .dark ? palette.textDark : palette.textLight
    }
    
    var body: some View {
        TextField(placeholder, text: $text)
            .focused($focused)
            .padding()
            .frame(height: 44)
            .foregroundColor(textColor)
            .background(background)
            .cornerRadius(14)
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(accent.opacity(focused ? 0.9 : 0), lineWidth: 2)
            )
            .shadow(color: .black.opacity(0.06), radius: 4, x: 2, y: 2)
            .shadow(color: accent.opacity(focused ? 0.35 : 0), radius: focused ? 8 : 0)
            .animation(.easeOut(duration: 0.2), value: focused)
    }
}

// MARK: - Toggle Component
struct Toggle: View {
    let option: String
    let background: Color
    let accent: Color
    @State private var isOn = false
    
    var body: some View {
        HStack {
            Text(option)
                .foregroundColor(.primary)
            Spacer()
            SwiftUI.Toggle("", isOn: $isOn)
                .labelsHidden()
                .toggleStyle(SwitchToggleStyle(tint: accent))
        }
        .padding()
        .frame(height: 48)
        .background(background)
        .cornerRadius(14)
        .shadow(color: .black.opacity(0.06), radius: 4, x: 1, y: 2)
    }
}

// MARK: - Helpers
extension View {
    
    func readHeight(_ onChange: @escaping (CGFloat) -> Void) -> some View {
        background(
            GeometryReader { proxy in
                Color.clear.onAppear {
                    onChange(proxy.size.height)
                }
            }
        )
    }
    
    func cardButton(_ color: Color) -> some View {
        font(.headline.bold())
            .frame(maxWidth: .infinity)
            .padding()
            .background(color)
            .foregroundColor(.white)
            .cornerRadius(16)
            .shadow(color: color.opacity(0.35), radius: 8)
    }
}

#Preview {
    PickerView { data in
      
    }
}

#Preview("PickerView – data flow test") {
    PickerPreviewHarness()
}

struct PickerPreviewHarness: View {
    @State private var receivedData: ExperimentData?

    var body: some View {
        VStack(spacing: 20) {
            PickerView { data in
                receivedData = data
            }

            if let data = receivedData {
                Text("✅ Data received")
                    .font(.headline)
                    .foregroundColor(.green)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Source: \(data.source.rawValue)")
                    Text("Independent: \(data.independent)")
                    Text("Dependent: \(data.dependent)")
                    Text("Points: \(data.points.count)")
                }
                .font(.caption)
                .multilineTextAlignment(.leading)
            } else {
                Text("❌ No data yet")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
    }
}


