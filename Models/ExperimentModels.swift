//
//  ExperimentModels.swift
//  AeroLab
//
//  Created by Pranav on 25/12/2025.
//

import Foundation

enum DataSourceType: String, Codable {
    case manual
    case generated
}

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

struct DataPoint: Identifiable, Codable {
    var id = UUID()
    let x: Double
    let y: Double
    let uncertainty: Double?
}

enum RegressionType: String, Codable {
    case linear
    case parabolic
    case sinusoidal
}

struct ExperimentData: Codable {
    var id = UUID()
    let source: DataSourceType
    let independent: String
    let dependent: String
    let points: [DataPoint]
    var regressionType: RegressionType
}
