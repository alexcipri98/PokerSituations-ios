import SwiftUI

struct SituationView: View {
    @StateObject private var viewModel = SituationViewModel()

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
        }
        .sheet(isPresented: $viewModel.showFeedback) {
            viewModel.loadNext()
        } content: {
            if let feedbackSituation = viewModel.feedbackSituation {
                FeedbackView(
                    wasCorrect: viewModel.wasCorrect,
                    correctAction: feedbackSituation.correctAction.type,
                    explanation: feedbackSituation.explanation,
                    onNext: {
                        viewModel.showFeedback = false
                    }
                )
            }
        }
        .onAppear {
            viewModel.load()
        }
        .onDisappear {
            viewModel.endSession()
        }
    }
}
