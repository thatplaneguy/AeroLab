//
//  SampleDataGenerator.swift
//  AeroLab
//
//  Created by Pranav on 25/12/2025.
//

import Foundation

final class SampleDataGenerator {
    
    static func generate(
        scenario: SampleScenario,
        count: Int = 12
    ) -> ExperimentData {
        
        let points: [DataPoint]
        
        switch scenario {
                
            case .wingspanVsFlightTime:
                points = generateWingspanVsTime(count: count)
                
            case .massVsDistance:
                points = generateMassVsDistance(count: count)
                
            case .launchAngleVsRange:
                points = generateAngleVsRange(count: count)
        }
        
        return ExperimentData(
            source: .generated,
            independent: scenario.independent.displayName,
            dependent: scenario.dependent.displayName,
            points: points,
            regressionType: scenario.regressionType
        )
    }
    
}

private extension SampleDataGenerator {
    
    static func generateWingspanVsTime(count: Int) -> [DataPoint] {
        let wingspans = stride(from: 15.0, through: 45.0, by: 30.0 / Double(count - 1))
        
        return wingspans.map { w in
            let base = 0.08 * w - 0.0009 * pow(w, 2)
            let noise = Double.random(in: -0.15...0.15)
            return DataPoint(
                x: w,
                y: max(0.5, base + noise),
                uncertainty: Double.random(in: 0.05...0.12)
            )
        }
    }
    
    static func generateMassVsDistance(count: Int) -> [DataPoint] {
        let masses = stride(from: 2.0, through: 8.0, by: 6.0 / Double(count - 1))
        
        return masses.map { m in
            let base = -pow(m - 5, 2) + 25
            let noise = Double.random(in: -1.2...1.2)
            return DataPoint(
                x: m,
                y: max(2, base + noise),
                uncertainty: Double.random(in: 0.8...1.5)
            )
        }
    }
    
    static func generateAngleVsRange(count: Int) -> [DataPoint] {
        let angles = stride(from: 15.0, through: 75.0, by: 60.0 / Double(count - 1))
        
        return angles.map { a in
            let radians = a * .pi / 180
            let base = sin(2 * radians) * 20
            let noise = Double.random(in: -1.0...1.0)
            return DataPoint(
                x: a,
                y: max(1, base + noise),
                uncertainty: Double.random(in: 0.7...1.3)
            )
        }
    }
}
