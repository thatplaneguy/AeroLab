//
//  ProgressManager.swift
//  AeroLab
//
//  Created by Pranav on 22/10/2025.
//

import SwiftUI

@MainActor
class ProgressManager: ObservableObject {
    static let shared = ProgressManager()

    @Published var lessonProgress: [String: Double] = [:]
    @Published private(set) var quizScores: [String: Double] = [:]
    @Published var arDidRequestContinue: Bool = false

    @Published var currentExperimentData: ExperimentData?
    @Published var generatedGraphSettings: [UUID: GraphCustomizationModel] = [:]

    @Published var manualExperiments: [ExperimentData] = []

    @Published var interests: [String: Double] = [
        "Aerospace": 0.5,
        "Maths": 0.5,
        "Materials": 0.5,
        "Data Analysis": 0.5
    ]

    private let saveURL: URL

    private init() {
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        saveURL = documents.appendingPathComponent("progress.json")

        load()
    }

    func updateProgress(for lesson: String, to value: Double) {
        lessonProgress[lesson] = min(max(value, 0.0), 1.0)
        save()
    }

    func resetAllProgress() {
        lessonProgress = [:]
        quizScores = [:]
        manualExperiments = []
        save()
        interests = [
            "Aerospace": 0.5,
            "Maths": 0.5,
            "Materials": 0.5,
            "Data Analysis": 0.5
        ]
    }

    func quizAttemptsCount() -> Int {
        return quizScores.count
    }

    func totalProgress(using projects: [Project]) -> Double {
        guard !projects.isEmpty else { return 0.0 }


        let total = projects.map { project in
            lessonProgress[project.title] ?? 0.0
        }.reduce(0, +)

        return total / Double(projects.count)
    }


    func completedLessonCount(using projects: [Project]) -> Int {
        projects.filter { project in
            (lessonProgress[project.title] ?? 0.0) >= 1.0
        }.count
    }

    func totalLessonCount(using projects: [Project]) -> Int {
        projects.count
    }

    func startedLessonCount(using projects: [Project]) -> Int {
        projects.filter { project in
            (lessonProgress[project.title] ?? 0.0) > 0.0
        }.count
    }

    func progress(for lesson: String) -> Double {
        lessonProgress[lesson] ?? 0
    }

    func startNewExperiment(_ data: ExperimentData) {
        currentExperimentData = data
    }

    func clearCurrentExperiment() {
        currentExperimentData = nil
    }

    func hasCompletedQuiz(for lesson: String) -> Bool {
        quizScores[lesson] != nil
    }


    func submitQuizScore(for lesson: String, score: Double) {
        guard quizScores[lesson] == nil else { return }
        quizScores[lesson] = min(max(score, 0), 1)
        save()
    }

    func averageQuizScore() -> Double {
        guard !quizScores.isEmpty else { return 0 }
        let total = quizScores.values.reduce(0, +)
        return total / Double(quizScores.count)
    }

    func quizScore(for lesson: String, totalQuestions: Int) -> Int? {
        guard let percentage = quizScores[lesson] else { return nil }
        return Int(round(percentage * Double(totalQuestions)))
    }


    private func save() {
        do {
            let payload = PersistedData(
                lessonProgress: lessonProgress,
                quizScores: quizScores,
                manualExperiments: manualExperiments,
                interests: interests
            )
            let data = try JSONEncoder().encode(payload)
            try data.write(to: saveURL)
        } catch {
            print("Fatal error saving progress: \(error)")
        }
    }


    private func load() {
        do {
            let data = try Data(contentsOf: saveURL)
            let decoded = try JSONDecoder().decode(PersistedData.self, from: data)
            lessonProgress = decoded.lessonProgress
            quizScores = decoded.quizScores
            manualExperiments = decoded.manualExperiments
            interests = decoded.interests
        } catch {
            lessonProgress = [:]
            quizScores = [:]
            manualExperiments = []
            interests = [
                "Aerospace": 0.5,
                "Maths": 0.5,
                "Materials": 0.5,
                "Data Analysis": 0.5
            ]
        }
    }

    private struct PersistedData: Codable {
        let lessonProgress: [String: Double]
        let quizScores: [String: Double]
        let manualExperiments: [ExperimentData]
        let interests: [String: Double]
    }

}
