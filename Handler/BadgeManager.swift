//
//  BadgeManager.swift
//  AeroLab
//
//  Created by Pranav on 23/11/2025.
//

import SwiftUI

@MainActor
class BadgeManager: ObservableObject {
    static var shared = BadgeManager() // global access
    
    @Published var badges: [BadgeModel] = []
    @Published var activeBanner: AchievementBanner?
    @Published var showBanner = false
    @Published var bannerQueue: [AchievementBanner] = []
    @Published var isShowingBanner = false

    
    private let saveKey = "UnlockedBadges"

    init() {
        setupBadges()
        loadBadgesState() // restore unlocked badges
    }
    
    // MARK: - Setup All Badges
    private func setupBadges() {
        badges = [
            // Onboarding
            BadgeModel(title: "Completed Onboarding", systemImage: "checkmark.seal"),
            BadgeModel(title: "Daily Streak 3", systemImage: "flame"),
            BadgeModel(title: "Daily Streak 7", systemImage: "flame.fill"),
            
            // Lessons
            BadgeModel(title: "Start First Lesson", systemImage: "play.fill"),
            BadgeModel(title: "Completed First Lesson", systemImage: "book"),
            BadgeModel(title: "Completed 5 Lessons", systemImage: "book.circle"),
            BadgeModel(title: "Completed All Lessons", systemImage: "books.vertical"),
            
            //Quiz
            BadgeModel(title: "Complete First Quiz", systemImage: "text.document.fill"),
            BadgeModel(title: "Full Marks", systemImage: "tray.full.fill"),
            
            // Experiments
            BadgeModel(title: "Started First Experiment", systemImage: "flask"),
            BadgeModel(title: "Completed First Experiment", systemImage: "flask.fill"),
            
            // Customisation
            BadgeModel(title: "Changed App Theme", systemImage: "paintbrush"),
            BadgeModel(title: "Used Dark Mode", systemImage: "moon"),
            BadgeModel(title: "Personalise AeroLab", systemImage: "person"),
            
            // STEM Topics
            BadgeModel(title: "Viewed Aerodynamics", systemImage: "wind"),
            BadgeModel(title: "Viewed Propulsion", systemImage: "fuelpump"),
            BadgeModel(title: "Viewed Forces", systemImage: "arrow.triangle.2.circlepath"),
            
            // Growth
            BadgeModel(title: "First Week Completed", systemImage: "calendar"),
            BadgeModel(title: "Consistent 30 Days", systemImage: "calendar.circle"),
            
            // misc
            BadgeModel(title: "STEM Expert", systemImage: "sparkles"),
            BadgeModel(title: "AeroLab Pioneer", systemImage: "airplane")
        ]
    }
    
    // MARK: - Persistent Storage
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
    
    // MARK: - Unlock Badge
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
        // already showing something → wait
        guard !isShowingBanner else { return }
        guard let next = bannerQueue.first else { return }

        activeBanner = next
        bannerQueue.removeFirst()
        isShowingBanner = true

        triggerHaptic()

        withAnimation {
            showBanner = true
        }

        // auto-dismiss after 2.2 seconds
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
            self.processQueue()   // show next one
        }
    }

    
    func triggerHaptic() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
    
    // MARK: - Reset All Badges
    func resetAllBadges() {
        for i in badges.indices {
            badges[i].unlocked = false
        }
        saveBadgesState()

        // Reset banner UI
        activeBanner = nil
        showBanner = false
    }

}
