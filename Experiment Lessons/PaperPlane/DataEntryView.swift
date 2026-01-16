//
//  DataEntryView.swift
//  AeroLab
//
//  Created by Pranav on 01/01/2026.
//

import SwiftUI

struct DataEntryView: View {
    @Binding var path: NavigationPath
    @EnvironmentObject var progressManager: ProgressManager

    @State private var rowCount: Int = 12
    @State private var columnCount: Int = 3
    @State private var tableCreated = false
    @State private var dataSaved = false   // ← NEW STATE

    @State private var columnTitles: [String] = []
    @State private var data: [[String]] = []

    @State private var selectedRegression: RegressionType = .parabolic
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"

    private var palette: ThemePalette { ThemeManager.themes[lessonThemeColor]! }
    private var accentColor: Color { colorScheme == .dark ? palette.accentDark : palette.accentLight }
    private var backgroundColor: Color { colorScheme == .dark ? palette.backgroundDark : palette.backgroundLight }

    var body: some View {
        LessonContainer(
            path: $path,
            projectTitle: "Paper Plane Experiment",
            totalScreens: 5,
            currentScreenIndex: 4,
            title: "Recording experimental data",
            showCard: true,
            onContinue: {
                path.append("ReflectionView")
            },
            onPrevious: {
                path.removeLast()
            }
        ) {
            VStack(alignment: .leading, spacing: 16) {

                // ✅ Show completion message if saved
                if dataSaved {
                    Text("Your experiment data has been saved. Should you wish to visualise this data as a graph, you can do so by viewing the AR Flight Lab lesson.\n Your data will not be saved if  you did not appropriately fill out the table.")
                        .fontWeight(.semibold)
                        .padding()
                } else {

                    if !tableCreated {
                        Text("Before recording data, decide how your table should be structured. Note that your last column must be the Absolute Uncertainty of the dependent variable in the measurement. Uncertainty does not have units. Include the value only (no ±)")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(Color.colorGunMetal)
                            .padding(.bottom, 10)

                        Stepper("Number of columns: \(columnCount)", value: $columnCount, in: 3...3)
                        Stepper("Number of rows: \(rowCount)", value: $rowCount, in: 1...75)

                        Button {
                            createTable()
                            tableCreated = true
                        } label: {
                            Text("Create data table")
                                .font(.system(size: 16, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(accentColor)
                                .foregroundStyle(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }

                    } else {

                        Text("Enter the variable followed by the unit in the first row, eg Launch Angle / º, or Mass / kg. Uncertainty will be the last column and for the dependent variable only.")
                            .font(.caption)
                            .foregroundStyle(Color.colorGunMetal)

                        dataTable

                        Button("Save Data") {
                            saveTableToProgressManager()
                            // Clear the table and show completion
                            tableCreated = false
                            dataSaved = true
                        }
                        .cardButton(accentColor)

                    }
                }
            }
            .padding(.vertical, 8)
        }
    }

    // MARK: - Table View
    private var dataTable: some View {
        ScrollView(.horizontal) {
            VStack(alignment: .leading, spacing: 8) {

                // Column headers
                HStack(spacing: 8) {
                    ForEach(columnTitles.indices, id: \.self) { col in
                        if col == columnTitles.count - 1 { // last column = Uncertainty
                            TextField("", text: $columnTitles[col])
                                .font(.system(size: 14, weight: .semibold))
                                .frame(width: 140)
                                .padding(6)
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(8)
                                .foregroundColor(.black)
                                .disabled(true)
                        } else {

                            TextField("Variable & Units", text: $columnTitles[col])
                                .textFieldStyle(.roundedBorder)
                                .frame(width: 140)
                        }
                    }
                }

                // Divider under column headers
                Capsule()
                    .fill(Color.colorGunMetal)
                    .frame(height: 1)

                // Data rows
                ForEach(data.indices, id: \.self) { row in
                    HStack(spacing: 8) {
                        ForEach(data[row].indices, id: \.self) { col in
                            TextField("", text: $data[row][col])
                                .textFieldStyle(.roundedBorder)
                                .frame(width: 140)
                                .keyboardType(.decimalPad)
                                .onChange(of: data[row][col]) { newValue in
                                    // Allow only digits and one dot
                                    let filtered = newValue.filter { "0123456789.".contains($0) }
                                    let parts = filtered.split(separator: ".")
                                    if parts.count > 2 {
                                        let cleaned = parts[0] + "." + parts[1]
                                        data[row][col] = String(cleaned)
                                    } else {
                                        data[row][col] = filtered
                                    }
                                }
                        }
                    }
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(backgroundColor)
            )
        }
    }

    // MARK: - Table Setup
    private func createTable() {
        columnTitles = Array(repeating: "", count: columnCount)

        if columnCount > 0 {
            columnTitles[columnCount - 1] = "Uncertainty"
        }

        data = Array(
            repeating: Array(repeating: "", count: columnCount),
            count: rowCount
        )
    }

    // MARK: - Save to Progress Manager
    private func saveTableToProgressManager() {
        guard columnTitles.count >= 3 else { return }

        // Map first column → independent, second → dependent
        let independent = columnTitles[0]
        let dependent =  columnTitles[1]

        var points: [DataPoint] = []

        for row in data {
            if let x = Double(row[0]),
               let y = Double(row[1]) {
                let uncertainty = row.last.flatMap { Double($0) }
                points.append(DataPoint(x: x, y: y, uncertainty: uncertainty))
            }
        }

        let experiment = ExperimentData(
            source: .manual,
            independent: independent,
            dependent: dependent,
            points: points,
            regressionType: selectedRegression
        )

        progressManager.manualExperiments.append(experiment)
    }
}

#Preview {
    NavigationStack {
        DataEntryView(
            path: .constant(NavigationPath())
        )
        .environmentObject(ProgressManager.shared)
    }
}
