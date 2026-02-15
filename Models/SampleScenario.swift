//
//  SampleScenario.swift
//  AeroLab
//
//  Created by Pranav on 25/12/2025.
//


import Foundation

enum SampleScenario: CaseIterable, Identifiable {
    case wingspanVsFlightTime
    case massVsDistance
    case launchAngleVsRange

    var id: String { title }

    var title: String {
        switch self {
            case .wingspanVsFlightTime:
                return "Wingspan vs Flight Time"
            case .massVsDistance:
                return "Mass vs Distance"
            case .launchAngleVsRange:
                return "Launch Angle vs Range"
        }
    }

    var independent: Variable {
        switch self {
            case .wingspanVsFlightTime: return .wingspan
            case .massVsDistance: return .mass
            case .launchAngleVsRange: return .launchAngle
        }
    }

    var dependent: Variable {
        switch self {
            case .wingspanVsFlightTime: return .flightTime
            case .massVsDistance: return .distance
            case .launchAngleVsRange: return .distance
        }
    }

    var regressionType: RegressionType {
        switch self {
            case .wingspanVsFlightTime: return .linear
            case .massVsDistance: return .parabolic
            case .launchAngleVsRange: return .sinusoidal
        }
    }
}
