//
//  LessonRecommendationModel.swift
//  AeroLab
//
//  Created by Pranav on 07/02/2026.
//

import CoreML
import Foundation

class LessonRecommendationModel {
    private let model: MLModel
    
    init() throws {
        guard let modelURL = Bundle.main.url(forResource: "MLModels/CompiledModel", withExtension: "mlmodelc") else {
            throw NSError(domain: "ModelNotFound", code: 404)
        }

        self.model = try MLModel(contentsOf: modelURL)
    }

    // Predict function which was made by AI
    func predict(
        interest_aero: Int64,
        interest_maths: Int64,
        interest_materials: Int64,
        interest_data_analysis: Int64,
        avg_score: Int64,
        recent_score: Int64,
        attempts: Int64,
        difficulty_pref: String
    ) throws -> (lesson: String, probabilities: [String: Double]) {

        let input: [String: Any] = [
            "interest_aero": interest_aero,
            "interest_maths": interest_maths,
            "interest_materials": interest_materials,
            "interest_data_analysis": interest_data_analysis,
            "avg_score": avg_score,
            "recent_score": recent_score,
            "attempts": attempts,
            "difficulty_pref": difficulty_pref
        ]

        let provider = try MLDictionaryFeatureProvider(dictionary: input)
        let prediction = try model.prediction(from: provider)

        let lesson = prediction.featureValue(for: "recommended_lesson")!.stringValue
        let probabilities = prediction.featureValue(for: "recommended_lessonProbability")!.dictionaryValue as! [String: Double]

        return (lesson, probabilities)
    }

}
