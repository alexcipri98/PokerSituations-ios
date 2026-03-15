import SwiftUI

struct MainSectionContainerView: View {
    @StateObject private var router = NavigationRouter.shared

    var body: some View {
        Group {
            switch router.currentSection {
            case .practice:
                SituationView()
            case .stats:
                StatsView()
            case .learning:
                LearningView()
            case .profile:
                Text("Profile Screen")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(PokerColors.screenBackground)
                    .foregroundColor(PokerColors.textPrimary)
            case .settings:
                Text("Settings Screen")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(PokerColors.screenBackground)
                    .foregroundColor(PokerColors.textPrimary)
            }
        }
        .transaction { transaction in
            transaction.animation = nil
        }
        .onChange(of: router.shouldOpenPractice, initial: false) { _, shouldOpen in
            if shouldOpen {
                router.currentSection = .practice
                router.shouldOpenPractice = false
            }
        }
        .onChange(of: router.shouldOpenStats, initial: false) { _, shouldOpen in
            if shouldOpen {
                router.currentSection = .stats
                router.shouldOpenStats = false
            }
        }
        .onChange(of: router.shouldOpenLearn, initial: false) { _, shouldOpen in
            if shouldOpen {
                router.currentSection = .learning
                router.shouldOpenLearn = false
            }
        }
        .onChange(of: router.shouldOpenProfile, initial: false) { _, shouldOpen in
            if shouldOpen {
                router.currentSection = .profile
                router.shouldOpenProfile = false
            }
        }
        .onChange(of: router.shouldOpenSettings, initial: false) { _, shouldOpen in
            if shouldOpen {
                router.currentSection = .settings
                router.shouldOpenSettings = false
            }
        }
    }
}
