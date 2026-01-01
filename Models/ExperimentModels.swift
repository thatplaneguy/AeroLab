//
//  ExperimentModels.swift
//  AeroLab
//
//  Created by Pranav on 25/12/2025.
//

import Foundation

// MARK: - Data Source

enum DataSourceType: String, Codable {
    case manual
    case generated
}

// MARK: - Variables

enum Variable: String, Codable, CaseIterable {
    case wingspan
    case mass
    case flightTime
    case distance
    case launchAngle

    var name: String {
        switch self {
        case .wingspan: return "Wingspan"
        case .mass: return "Mass"
        case .flightTime: return "Flight Time"
        case .distance: return "Distance Travelled"
        case .launchAngle: return "Launch Angle"
        }
    }

    var unit: String {
        switch self {
        case .wingspan: return "cm"
        case .mass: return "g"
        case .flightTime: return "s"
        case .distance: return "m"
        case .launchAngle: return "°"
        }
    }

    var displayName: String {
        "\(name) (\(unit))"
    }
}

// MARK: - Data Point

struct DataPoint: Identifiable, Codable {
    let id = UUID()
    let x: Double
    let y: Double
    let uncertainty: Double?
}

// MARK: - Regression Type
enum RegressionType: String, Codable {
    case linear
    case parabolic
    case sinusoidal
}


// MARK: - Experiment Data

struct ExperimentData: Codable {
    let id = UUID()
    let source: DataSourceType
    let independent: Variable
    let dependent: Variable
    let points: [DataPoint]
    let regressionType: RegressionType
}
