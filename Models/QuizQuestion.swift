//
//  QuizQuestion.swift
//  AeroLab
//
//  Created by Pranav on 13/12/2025.
//


import SwiftUI

// MARK: - Core Models

struct QuizQuestion: Identifiable {
    let id = UUID()
    let question: String
    let answers: [String]
    let correctIndex: Int
    
    init(
        question: String,
        correctAnswer: String,
        wrongAnswers: [String]
    ) {
        var allAnswers = wrongAnswers + [correctAnswer]
        allAnswers.shuffle()
        
        self.question = question
        self.answers = allAnswers
        self.correctIndex = allAnswers.firstIndex(of: correctAnswer)!
    }
}

struct QuizData {
    let questions: [QuizQuestion]
}

// MARK: - Reusable Quiz Card
struct QuizCardView: View {
    
    @AppStorage("lessonThemeColor") private var lessonThemeColor: String = "default"
    @Environment(\.colorScheme) private var colorScheme
    
    private var palette: ThemePalette {
        ThemeManager.themes[lessonThemeColor] ?? ThemeManager.themes["default"]!
    }
    
    private var cardColor: Color { colorScheme == .dark ? palette.cardDark : palette.cardLight }
    private var accentColor: Color { colorScheme == .dark ? palette.accentDark : palette.accentLight }
    private var textColor: Color { colorScheme == .dark ? palette.textDark : palette.textLight }
    
    let height: CGFloat
    let quiz: QuizData
    let lessonID: String
    
    @EnvironmentObject var progressManager: ProgressManager
    
    // MARK: - State
    @State private var selectedAnswers: [UUID: Int] = [:]
    @State private var hasAnswered: Set<UUID> = []
    @State private var showResults = false
    @State private var isLocked = false
    
    private let haptic = UIImpactFeedbackGenerator(style: .medium)
    
    private var score: Int {
        if isLocked {
            return progressManager.quizScore(for: lessonID, totalQuestions: quiz.questions.count) ?? 0
        } else {
            return quiz.questions.filter { selectedAnswers[$0.id] == $0.correctIndex }.count
        }
    }

    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 25)
                .foregroundStyle(cardColor)
                .shadow(color: Color.black.opacity(0.12), radius: 14, y: 8)
                .overlay(
                    RoundedRectangle(cornerRadius: 25)
                        .stroke(Color.gray.opacity(0.15), lineWidth: 1)
                )
            
            if showResults {
                ResultView(
                    score: score,
                    total: quiz.questions.count,
                    textColor: textColor,
                    accentColor: accentColor
                )
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 28) {
                        ProgressView(value: Double(hasAnswered.count), total: Double(quiz.questions.count))
                            .tint(accentColor)
                        
                        Text("Please click 'Complete Quiz' at the bottom once all questions are answered. Note that the quiz only allows one attempt.")
                            .font(.footnote)
                            .padding(.vertical, 5)
                            .foregroundStyle(textColor)
                        
                        // Questions
                        ForEach(quiz.questions) { question in
                            QuestionBlock(
                                question: question,
                                selectedIndex: selectedAnswers[question.id],
                                isLocked: hasAnswered.contains(question.id) || isLocked,
                                accentColor: accentColor,
                                textColor: textColor
                            ) { chosen in
                                guard !hasAnswered.contains(question.id) && !isLocked else { return }
                                haptic.impactOccurred()
                                selectedAnswers[question.id] = chosen
                                hasAnswered.insert(question.id)
                            }
                        }
                        
                        // Complete button
                        if hasAnswered.count == quiz.questions.count && !isLocked {
                            Button {
                                let percentage = Double(score) / Double(quiz.questions.count)
                                progressManager.submitQuizScore(for: lessonID, score: percentage)
                                
                                BadgeManager.shared.unlockBadge(withTitle: "Complete First Quiz")
                                
                                if score == quiz.questions.count
                                {
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 3)
                                    {
                                        BadgeManager.shared.unlockBadge(withTitle: "Full Marks")
                                    }
                                }
                                
                                withAnimation {
                                    showResults = true
                                    isLocked = true
                                }
                            } label: {
                                Text("Complete Quiz")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(accentColor)
                                    .clipShape(Capsule())
                            }
                        }
                    }
                    .padding(24)
                }
            }
        }
        .frame(height: height)
        .onAppear {
            // Lock if already completed
            isLocked = progressManager.hasCompletedQuiz(for: lessonID)
            if isLocked {
                showResults = true
                
            }
        }
    }
}


// MARK: - Question Block
private struct QuestionBlock: View {
    let question: QuizQuestion
    let selectedIndex: Int?
    let isLocked: Bool
    let accentColor: Color
    let textColor: Color
    let onSelect: (Int) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(question.question)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(textColor)
            
            VStack(spacing: 12) {
                ForEach(question.answers.indices, id: \.self) { index in
                    AnswerButton(
                        title: question.answers[index],
                        state: state(for: index),
                        accentColor: accentColor,
                        textColor: textColor,
                        disabled: isLocked
                    ) {
                        onSelect(index)
                    }
                }
            }
        }
        .opacity(isLocked ? 0.85 : 1)
    }
    
    private func state(for index: Int) -> AnswerState {
        guard let selectedIndex else { return .idle }
        if index == selectedIndex {
            return index == question.correctIndex ? .correct : .wrong
        }
        return .idle
    }
}

// MARK: - Answer Button
private enum AnswerState { case idle, correct, wrong }

private struct AnswerButton: View {
    let title: String
    let state: AnswerState
    let accentColor: Color
    let textColor: Color
    let disabled: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                Text(title)
                    .font(.system(size: 14, weight: .bold))
            }
            .foregroundStyle(textColor)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(background)
            .clipShape(Capsule())
        }
        .disabled(disabled)
        .buttonStyle(.plain)
    }
    
    private var background: Color {
        switch state {
        case .idle: return accentColor.opacity(0.35)
        case .correct: return Color.colorGreenLight
        case .wrong: return Color.colorCrimson.opacity(0.65)
        }
    }
    
    private var icon: String {
        switch state {
        case .idle: return "circle"
        case .correct: return "checkmark.circle.fill"
        case .wrong: return "xmark.circle.fill"
        }
    }
}

// MARK: - Results View
private struct ResultView: View {
    let score: Int
    let total: Int
    let textColor: Color
    let accentColor: Color
    
    var body: some View {
        
        VStack(spacing: 20) {
            Text("Quiz Complete!")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(textColor)
            
            Text("You scored \(score) out of \(total)")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(textColor)
            
 
            if(Double(score) / Double(total) <= 0.5)
            {
                Text("It is advised to retake the lessons and make sure you fully understand all of the content.")
                    .font(.system(size: 18, weight: .semibold))
                    .padding(.horizontal)
                    .foregroundStyle(textColor)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

