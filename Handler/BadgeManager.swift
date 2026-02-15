//
//  BadgeManager.swift
//  AeroLab
//
//  Created by Pranav on 23/11/2025.
//

import SwiftUI

@MainActor
class BadgeManager: ObservableObject {
    static var shared = BadgeManager()

    @Published var badges: [BadgeModel] = []
    @Published var activeBanner: AchievementBanner?
    @Published var showBanner = false
    @Published var bannerQueue: [AchievementBanner] = []
    @Published var isShowingBanner = false


    private let saveKey = "UnlockedBadges"

    init() {
        setupBadges()
        loadBadgesState()
    }

    // MARK: - Setup All Badges
    private func setupBadges() {
        badges = [
            // onboarding
            BadgeModel(title: "Completed Onboarding", systemImage: "checkmark.seal"),

            // lessons
            BadgeModel(title: "Start First Lesson", systemImage: "play.fill"),
            BadgeModel(title: "Completed First Lesson", systemImage: "book"),
            BadgeModel(title: "Completed All Lessons", systemImage: "books.vertical"),
            BadgeModel(title: "25% Complete", systemImage: "gauge.with.dots.needle.0percent"),
            BadgeModel(title: "50% Complete", systemImage: "gauge.with.dots.needle.50percent"),
            BadgeModel(title: "Nearly There", systemImage: "gauge.with.dots.needle.100percent"),

            // quiz
            BadgeModel(title: "Complete First Quiz", systemImage: "text.document.fill"),
            BadgeModel(title: "Full Marks", systemImage: "tray.full.fill"),
            BadgeModel(title: "Quiz Apprentice", systemImage: "text.book.closed"),
            BadgeModel(title: "Quiz Master", systemImage: "brain.head.profile"),

            // experiments
            BadgeModel(title: "Started First Experiment", systemImage: "flask"),
            BadgeModel(title: "Completed First Experiment", systemImage: "flask.fill"),

            // customisation
            BadgeModel(title: "Changed App Theme", systemImage: "paintbrush"),
            BadgeModel(title: "Used Dark Mode", systemImage: "moon"),
            BadgeModel(title: "Personalise AeroLab", systemImage: "person"),
        ]
    }

    private func loadBadgesState() {
        let savedTitles = UserDefaults.standard.array(forKey: saveKey) as? [String] ?? []
        for badge in badges {
            if savedTitles.contains(badge.title) {
                badge.unlocked = true
            }
        }
    }

    private func saveBadgesState() {
        let unlockedTitles = badges.filter { $0.unlocked }.map { $0.title }
        UserDefaults.standard.set(unlockedTitles, forKey: saveKey)
    }

    func unlockBadge(_ badgeID: UUID) {
        guard let index = badges.firstIndex(where: { $0.id == badgeID }) else { return }
        guard !badges[index].unlocked else { return }

        badges[index].unlocked = true
        saveBadgesState()

        let banner = AchievementBanner(
            badgeTitle: badges[index].title,
            systemImage: badges[index].systemImage
        )

        bannerQueue.append(banner)
        processQueue()
    }

    @MainActor
    func unlockBadge(withTitle title: String) {
        guard let badge = badges.first(where: { $0.title == title }) else { return }
        unlockBadge(badge.id)
    }


    private func processQueue() {
        guard !isShowingBanner else { return }
        guard let next = bannerQueue.first else { return }

        activeBanner = next
        bannerQueue.removeFirst()
        isShowingBanner = true

        triggerHaptic()

        withAnimation {
            showBanner = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 2.2) {
            self.dismissBanner()
        }
    }

    func dismissBanner() {
        withAnimation {
            self.showBanner = false
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            self.isShowingBanner = false
            self.activeBanner = nil
            self.processQueue()
        }
    }


    func triggerHaptic() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }

    func resetAllBadges() {
        for i in badges.indices {
            badges[i].unlocked = false
        }
        saveBadgesState()
        activeBanner = nil
        showBanner = false
    }

}
