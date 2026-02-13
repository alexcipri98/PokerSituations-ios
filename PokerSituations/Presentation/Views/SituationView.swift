import SwiftUI

struct SituationView: View {
    @StateObject private var viewModel = SituationViewModel()
    @State private var showStats = false
    @State private var showLearning = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, Color(hex: "#0B1220")],
                startPoint: .top,
                endPoint: .bottom
            )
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
                    // Hero cards + pot
                    HStack {
                        HeroCardsView(hero: situation.hero, pot: situation.pot)
                        Spacer()
                        ActivePotView(pot: situation.pot)
                    }
                    .padding(.horizontal)

                    // Bottom action zone
                    ActionButtonsView(
                        actions: situation.availableActions,
                        onAction: { action in
                            viewModel.submit(action: action)
                        }
                    )
                    .padding(.top, 16)
                    .padding(.bottom, 28)
                    .padding(.horizontal)
                    .background(
                        LinearGradient(
                            colors: [Color(hex: "#0B1220"), .black],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                }.opacity(viewModel.showFeedback ? 0.4 : 1.0)
            }
            if viewModel.showFeedback,
               let situation = viewModel.situation {

                FeedbackView(
                    wasCorrect: viewModel.wasCorrect,
                    explanation: situation.explanation,
                    onNext: viewModel.loadNext
                )
            }
        }
        .onAppear {
            viewModel.load()
        }
        .fullScreenCover(isPresented: $showStats) {
            StatsView()
        }
        .fullScreenCover(isPresented: $showLearning) {
            LearningView()
        }
    }
}
