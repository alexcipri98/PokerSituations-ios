//
//  RetrySituationView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI

struct RetrySituationView: View {
    let situation: PokerSituation
    @Environment(\.dismiss) private var dismiss
    @State private var showFeedback = false
    @State private var wasCorrect = false
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, Color(hex: "#0B1220")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 12) {
                // Header with close button
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 34, height: 34)
                            .background(Color.white.opacity(0.1))
                            .clipShape(Circle())
                    }
                    
                    Spacer()
                    
                    Text(L10n.retryBadge)
                        .font(.system(size: 11, weight: .bold))
                        .tracking(2)
                        .foregroundColor(Color(hex: "#E74C3C"))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(
                            Capsule()
                                .fill(Color(hex: "#E74C3C").opacity(0.12))
                        )
                }
                .padding(.top, 8)
                .padding(.horizontal)
                
                PokerTableView(situation: situation)
                    .padding(.horizontal)
                
                Spacer()
                
                HStack {
                    HeroCardsView(hero: situation.hero)
                    Spacer()
                    ActivePotView(pot: situation.pot)
                }
                .padding(.horizontal)
                
                ActionButtonsView(
                    actions: situation.availableActions,
                    onAction: { action in
                        submit(action: action)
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
            }
            .opacity(showFeedback ? 0.4 : 1.0)
            
            if showFeedback {
                FeedbackView(
                    wasCorrect: wasCorrect,
                    correctAction: situation.correctAction.type,
                    explanation: situation.explanation,
                    onNext: { dismiss() }
                )
            }
        }
    }
    
    private func submit(action: ActionType) {
        let correct = action == situation.correctAction.type
        wasCorrect = correct
        
        ProgressStore().recordResult(
            situationID: situation.id,
            isCorrect: correct
        )
        
        StatsManager.shared.record(
            situation: situation,
            selectedAction: action,
            isCorrect: correct
        )
        
        showFeedback = true
    }
}
