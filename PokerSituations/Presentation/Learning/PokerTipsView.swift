//
//  PokerTipsView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI
import Firebase

struct PokerTip: Identifiable {
    let id = UUID()
    let title: String
    let content: String
    let category: String
    
    static let quickTips: [PokerTip] = [
        PokerTip(
            title: NSLocalizedString("tip.1.title", comment: ""),
            content: NSLocalizedString("tip.1.content", comment: ""),
            category: NSLocalizedString("tip.1.category", comment: "")
        ),
        PokerTip(
            title: NSLocalizedString("tip.2.title", comment: ""),
            content: NSLocalizedString("tip.2.content", comment: ""),
            category: NSLocalizedString("tip.2.category", comment: "")
        ),
        PokerTip(
            title: NSLocalizedString("tip.3.title", comment: ""),
            content: NSLocalizedString("tip.3.content", comment: ""),
            category: NSLocalizedString("tip.3.category", comment: "")
        ),
        PokerTip(
            title: NSLocalizedString("tip.4.title", comment: ""),
            content: NSLocalizedString("tip.4.content", comment: ""),
            category: NSLocalizedString("tip.4.category", comment: "")
        ),
        PokerTip(
            title: NSLocalizedString("tip.5.title", comment: ""),
            content: NSLocalizedString("tip.5.content", comment: ""),
            category: NSLocalizedString("tip.5.category", comment: "")
        ),
        PokerTip(
            title: NSLocalizedString("tip.6.title", comment: ""),
            content: NSLocalizedString("tip.6.content", comment: ""),
            category: NSLocalizedString("tip.6.category", comment: "")
        ),
        PokerTip(
            title: NSLocalizedString("tip.7.title", comment: ""),
            content: NSLocalizedString("tip.7.content", comment: ""),
            category: NSLocalizedString("tip.7.category", comment: "")
        ),
        PokerTip(
            title: NSLocalizedString("tip.8.title", comment: ""),
            content: NSLocalizedString("tip.8.content", comment: ""),
            category: NSLocalizedString("tip.8.category", comment: "")
        )
    ]
}

struct PokerTipsView: View {
    @Environment(\.dismiss) private var dismiss
    let onViewComplete: ((LearningSection, TimeInterval) -> Void)?
    @State private var viewStartTime = Date()
    
    init(onViewComplete: ((LearningSection, TimeInterval) -> Void)? = nil) {
        self.onViewComplete = onViewComplete
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, Color(hex: "#0B1220")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    // Header
                    HStack(spacing: 14) {
                        Button(action: { dismiss() }) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(width: 40, height: 40)
                                .background(Color.white.opacity(0.08))
                                .clipShape(Circle())
                        }
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text(L10n.tipsTitle)
                                .font(.system(size: 22, weight: .black))
                                .foregroundColor(.white)
                            
                            Text(L10n.tipsSubtitle)
                                .font(.system(size: 11, weight: .semibold))
                                .tracking(1.5)
                                .foregroundColor(.white.opacity(0.4))
                        }
                        
                        Spacer()
                    }
                    .padding(.top, 8)
                    
                    ForEach(PokerTip.quickTips) { tip in
                        TipCard(tip: tip)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
        .onDisappear {
            let timeSpent = Date().timeIntervalSince(viewStartTime)
            onViewComplete?(.tips, timeSpent)
            Analytics.logEvent("learning_tips_view_duration", parameters: [
                "time_seconds": Int(timeSpent),
                "tips_count": PokerTip.quickTips.count
            ])
        }
    }
}

struct TipCard: View {
    let tip: PokerTip
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(tip.category)
                .font(.system(size: 10, weight: .bold))
                .tracking(1.5)
                .foregroundColor(Color(hex: "#F5A623"))
            
            Text(tip.title)
                .font(.system(size: 17, weight: .bold))
                .foregroundColor(.white)
            
            Text(tip.content)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.7))
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.white.opacity(0.06), lineWidth: 1)
                )
        )
    }
}
