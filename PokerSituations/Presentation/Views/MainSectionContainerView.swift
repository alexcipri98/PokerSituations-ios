import SwiftUI

struct MainSectionContainerView: View {
    @StateObject private var router = NavigationRouter.shared
    @State private var isShowingSideMenu = false

    var body: some View {
        sectionContent
        .safeAreaInset(edge: .top) {
            VStack(spacing: 0) {
                HeaderView(
                    onMenuTapped: {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            isShowingSideMenu = true
                        }
                    },
                    onTitleTapped: {
                        router.currentSection = .practice
                    }
                )
                .padding(.top, 8)
                .padding(.horizontal)
                .padding(.bottom, 8)
            }
            .background(PokerColors.screenBackground)
        }
        .overlay(
            SideMenuView(isShowing: $isShowingSideMenu)
                .ignoresSafeArea()
        )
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

    @ViewBuilder
    private var sectionContent: some View {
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
}
