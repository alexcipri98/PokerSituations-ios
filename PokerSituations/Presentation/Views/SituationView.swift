import SwiftUI

struct SituationView: View {
    @StateObject private var viewModel = SituationViewModel()
    @State private var showStats = false
    @State private var showLearning = false
    @StateObject private var router = NavigationRouter.shared

    var body: some View {
        ZStack {
            PokerColors.screenBackground
                .ignoresSafeArea()

            if viewModel.isLoading {
                LoadingSkeletonView()
            }
            else if viewModel.isEmpty {
                EmptyStateView {
                    viewModel.load()
                }
            }
            else if let situation = viewModel.situation {
                VStack(spacing: 12) {

                    // Header
                    HeaderView(
                        situation: situation,
                        onStatsTapped: { showStats = true },
                        onLearningTapped: { showLearning = true }
                    )
                        .padding(.top, 8)
                        .padding(.horizontal)

                    // Poker table (NO vertical padding)
                    PokerTableView(situation: situation)
                        .padding(.horizontal)

                    Spacer()

                    // Difficulty bar
                    HStack {
                        Spacer()
                        DifficultyBarView(difficulty: situation.difficulty)
                    }
                    .padding(.horizontal)

                    // Bottom panel: hero cards + action buttons
                    VStack(spacing: 32) {
                        HeroCardsView(hero: situation.hero)

                        ActionButtonsView(
                            actions: situation.availableActions,
                            onAction: { action in
                                viewModel.submit(action: action)
                            }
                        )
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 24)
                    .padding(.bottom, 34)
                    .background(
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color(hex: 0x0F2B3A),
                                        Color(hex: 0x0A1E2A)
                                    ],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .ignoresSafeArea(edges: .bottom)
                    )
                }.opacity(viewModel.showFeedback ? 0.4 : 1.0)
            }
            if viewModel.showFeedback,
               let situation = viewModel.situation {

                FeedbackView(
                    wasCorrect: viewModel.wasCorrect,
                    correctAction: situation.correctAction.type,
                    explanation: situation.explanation,
                    onNext: viewModel.loadNext
                )
            }
        }
        .onAppear {
            viewModel.load()
        }
        .onDisappear {
            viewModel.endSession()
        }
        .onChange(of: router.shouldOpenLearn) { shouldOpen in
            if shouldOpen {
                showLearning = true
                router.shouldOpenLearn = false
            }
        }
        .fullScreenCover(isPresented: $showStats) {
            StatsView()
        }
        .fullScreenCover(isPresented: $showLearning) {
            LearningView()
        }
    }
}
