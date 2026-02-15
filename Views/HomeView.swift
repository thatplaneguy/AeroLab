//
//  HomeView.swift
//  AeroLab
//
//  Created by Pranav on 29/09/2025.
//

import SwiftUI
import CoreML
import Foundation

struct HomeView: View {

    @Environment(\.colorScheme) private var colorScheme
    @EnvironmentObject var progressManager: ProgressManager
    @StateObject var viewModel = ProjectViewModel()
    @State private var conceptIndex: Int = 0
    @State private var quoteIndex: Int = 0


    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"

    var palette: ThemePalette {
        ThemeManager.themes[lessonThemeColor]!
    }

    var accentColor: Color { colorScheme == .dark ? palette.accentDark : palette.accentLight }
    var textColor: Color { colorScheme == .dark ? palette.textDark : palette.textLight }
    var backgroundColor: Color { colorScheme == .dark ? palette.backgroundDark : palette.backgroundLight }

    private let aeroConcepts: [String] = [
        "Induced drag is a consequence of lift itself; eliminating it entirely would require infinite wingspan.",
        "Stall is governed by angle of attack, not speed, which is why aircraft can stall at any airspeed.",
        "At low Reynolds numbers, viscous effects dominate, making small aircraft aerodynamics fundamentally different from full-scale jets.",
        "Aspect ratio improves efficiency by reducing downwash strength, not by increasing lift directly.",
        "Winglets work by weakening wingtip vortices, effectively increasing span without increasing structure.",
        "Parasite drag grows with velocity squared, which is why high-speed efficiency is more about drag reduction than thrust increase.",
        "Camber shifts the lift curve upward, allowing lift at zero or even negative angles of attack.",
        "Downwash tilts the lift vector rearward, meaning some lift is inevitably paid for in drag.",
        "Control surfaces generate moments by locally altering pressure distributions, not by ‘pushing air’ in a simple sense.",
        "Wing loading directly links mass to stall speed, shaping runway requirements and aircraft role.",
        "Laminar flow reduces skin-friction drag but is extremely sensitive to surface imperfections.",
        "In compressible flow, small changes in geometry can trigger shock waves with disproportionate drag penalties.",
        "Aircraft stability often comes from deliberate inefficiency, trading performance for predictability.",
        "Most aerodynamic optimisation is about managing losses rather than increasing peak lift.",
        "Engineering trade-offs are rarely about right versus wrong, but about which constraint matters most."
    ]


    private let aeroQuotes: [String] = [
        "What we know is a drop; what we don’t know is an ocean. – Isaac Newton",
        "Truth is ever to be found in simplicity, and not in the multiplicity and confusion of things. – Isaac Newton",
        "An experiment is a question which science poses to Nature. – Max Planck",
        "The scientist discovers a new type of ignorance with each advance. – Charles Kettering",
        "Science progresses best when observations force us to alter our preconceptions. – Vera Rubin",
        "The important thing is not to stop questioning. – Albert Einstein",
        "One must be careful not to confuse data with understanding. – Richard Feynman",
        "If you want to build a ship, don’t drum up people to collect wood; teach them to long for the sea. – Antoine de Saint-Exupéry",
        "The history of flight is the history of learning exactly how wrong our intuitions can be.",
        "The joy of engineering is not in knowing the answer, but in knowing why the answer is right.",
        "A good theory explains what we already know; a great one explains why we were surprised.",
        "Engineering is the art of making what you want from things you can get.",
        "Failure is a data point, not a verdict.",
        "The boundary between success and failure is usually a margin calculation.",
        "Progress is made by those willing to look foolish asking simple questions."
    ]

    var body: some View
    {
        let totalProgress = progressManager.totalProgress(using: viewModel.projects)

        GeometryReader { geo in
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    VStack(alignment: .leading, spacing: 8) {
                        Text("AEROLAB")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .textCase(.uppercase)
                            .tracking(1.5)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        Text("Home")
                            .font(.system(size: 40, weight: .bold, design: .rounded))
                            .foregroundColor(textColor)

                        Rectangle()
                            .fill(accentColor.opacity(0.4))
                            .frame(width: 50, height: 4)
                            .cornerRadius(2)
                    }
                    .padding(.horizontal)
                    .padding(.top, 20)

                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            Image(systemName: "books.vertical.circle.fill")
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(
                                    Color(red: 0.55, green: 0.45, blue: 0.35),
                                    Color(red: 0.80, green: 0.70, blue: 0.60)
                                )
                                .font(.title2)

                            Text("Learning Progress")
                                .font(.headline)
                                .bold()
                                .foregroundColor(textColor)
                        }

                        ProgressView(value: progressManager.totalProgress(using: viewModel.projects))
                            .tint(accentColor)
                            .frame(width: geo.size.width * 0.35)

                        Text("\(Int(progressManager.totalProgress(using: viewModel.projects) * 100))% completed")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(backgroundColor.opacity(0.7))
                    .shadow(color: Color.gray.opacity(0.3), radius: 5, x: 0, y: 3)
                    .cornerRadius(20)
                    .padding(.horizontal)
                    .onChange(of: totalProgress) { newValue in
                        if newValue >= 0.25 {
                            BadgeManager.shared.unlockBadge(withTitle: "25% Complete")
                        }
                        if newValue >= 0.50 {
                            BadgeManager.shared.unlockBadge(withTitle: "50% Complete")
                        }
                        if newValue >= 0.90 {
                            BadgeManager.shared.unlockBadge(withTitle: "Nearly There")
                        }
                        if newValue >= 1.0 {
                            BadgeManager.shared.unlockBadge(withTitle: "Completed All Lessons")
                        }
                    }


                    VStack(alignment: .leading, spacing: 8)
                    {
                        HStack
                        {
                            Image(systemName: "star.circle.fill")
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(
                                    Color(red: 0.92, green: 0.68, blue: 0.20),
                                    Color(red: 1.00, green: 0.88, blue: 0.58)
                                )
                                .font(.title2)

                            Text("Average Score")
                                .font(.headline)
                                .foregroundStyle(textColor)
                        }

                        let avgScore = progressManager.averageQuizScore()

                        ZStack {

                            Circle()
                                .stroke(
                                    Color.gray.opacity(0.3),
                                    style: StrokeStyle(lineWidth: 10, lineCap: .round)
                                )

                            Circle()
                                .trim(from: 0, to: CGFloat(avgScore))
                                .stroke(
                                    accentColor,
                                    style: StrokeStyle(lineWidth: 10, lineCap: .round)
                                )
                                .rotationEffect(.degrees(-90))

                            Text("\(Int(avgScore * 100))%")
                                .font(.headline)
                                .bold()
                                .foregroundColor(textColor)
                        }
                        .frame(width: 60, height: 60)
                        .padding(.top)

                    }
                    .onAppear {
                        awardQuizBadges()
                    }
                    .onChange(of: progressManager.quizScores) { _ in
                        awardQuizBadges()
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(backgroundColor.opacity(0.7))
                    .shadow(color: Color.gray.opacity(0.3), radius: 5, x: 0, y: 3)
                    .cornerRadius(20)
                    .padding(.horizontal)



                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            Image(systemName: "brain.head.profile")
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(
                                    Color(red: 0.35, green: 0.55, blue: 0.85),
                                    Color(red: 0.55, green: 0.75, blue: 1.0)
                                )
                                .font(.title2)

                            Text("Lesson Recommendation")
                                .font(.headline)
                                .bold()
                                .foregroundColor(textColor)
                        }

                        let recommendation: (lesson: String, probabilities: [String: Double]) = {
                            do {
                                let recommender = try LessonRecommendationModel()
                                return try recommender.predict(
                                    interest_aero: Int64(progressManager.interests["Aerospace"]! * 100),
                                    interest_maths: Int64(progressManager.interests["Maths"]! * 100),
                                    interest_materials: Int64(progressManager.interests["Materials"]! * 100),
                                    interest_data_analysis: Int64(progressManager.interests["Data Analysis"]! * 100),
                                    avg_score: Int64(progressManager.averageQuizScore() * 100),
                                    recent_score: Int64(progressManager.averageQuizScore() * 100),
                                    attempts: 5,
                                    difficulty_pref: "medium"
                                )
                            } catch {
                                return ("N/A", [:])
                            }
                        }()


                        Text("AeroLab recommends you try:")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        Text(recommendation.lesson)
                            .font(.title2.bold())
                            .foregroundColor(accentColor)
                            .padding(.top, 2)

                        VStack(alignment: .leading, spacing: 2) {
                            Text("Recommendations are only estimates, based off of your current interests and scores. You can change your interests by viewing the onboarding again.\n\nLessons you may like: ")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                                .padding(.top, 4)

                            ForEach(
                                Array(
                                    recommendation.probabilities
                                        .sorted(by: { $0.value > $1.value })
                                        .enumerated()
                                ),
                                id: \.element.key
                            ) { index, item in

                                let lesson = item.key
                                let prob = item.value

                                if prob > 0.15 {
                                    Text("\(index + 1). \(lesson)")
                                        .font(.caption2)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(backgroundColor.opacity(0.7))
                    .shadow(color: Color.gray.opacity(0.3), radius: 5, x: 0, y: 3)
                    .cornerRadius(20)
                    .padding(.horizontal)


                    VStack(alignment: .leading, spacing: 8)
                    {
                        HStack
                        {
                            Image(systemName: "airplane.circle.fill")
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(
                                    Color(red: 0.35, green: 0.55, blue: 0.45),
                                    Color(red: 0.78, green: 0.90, blue: 0.80)
                                )
                                .font(.title2)

                            Text("Daily Concept")
                                .font(.headline)
                                .foregroundStyle(textColor)
                        }

                        Text(aeroConcepts[conceptIndex])
                            .font(.subheadline)
                            .foregroundColor(textColor)
                            .padding(.top, 10)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(backgroundColor.opacity(0.7))
                    .shadow(color: Color.gray.opacity(0.3), radius: 5, x: 0, y: 3)
                    .cornerRadius(20)
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 8)
                    {
                        HStack
                        {
                            Image(systemName: "quote.bubble.fill")
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(
                                    Color(red: 0.55, green: 0.45, blue: 0.70),
                                    Color(red: 0.82, green: 0.76, blue: 0.90)
                                )
                                .font(.title2)

                            Text("Quote")
                                .font(.headline)
                                .foregroundStyle(textColor)
                        }

                        HStack(alignment: .top, spacing: 10) {

                            Rectangle()
                                .fill(accentColor.opacity(0.6))
                                .frame(width: 4)
                                .cornerRadius(2)

                            Text(aeroQuotes[quoteIndex])
                                .font(.subheadline)
                                .italic()
                                .foregroundColor(textColor)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(.top, 4)

                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(backgroundColor.opacity(0.7))
                    .shadow(color: Color.gray.opacity(0.3), radius: 5, x: 0, y: 3)
                    .cornerRadius(20)
                    .padding(.horizontal)


                }
            }
            .onAppear {
                chooseAeroConcept()
                chooseAeroQuote()
            }

        }
    }

    private func awardQuizBadges() {
        let attempts = progressManager.quizAttemptsCount()
        let avgScore = progressManager.averageQuizScore()

        if attempts >= 3 {
            BadgeManager.shared.unlockBadge(withTitle: "Quiz Apprentice")
        }

        if attempts >= 3 && avgScore >= 0.8 {
            BadgeManager.shared.unlockBadge(withTitle: "Quiz Master")
        }
    }

    func chooseAeroConcept() {
        guard !aeroConcepts.isEmpty else { return }
        conceptIndex = Int.random(in: 0..<aeroConcepts.count)
    }

    func chooseAeroQuote() {
        guard !aeroQuotes.isEmpty else { return }
        quoteIndex = Int.random(in: 0..<aeroQuotes.count)
    }
}

#Preview {
    HomeView()
        .environmentObject(ProgressManager.shared)
}
