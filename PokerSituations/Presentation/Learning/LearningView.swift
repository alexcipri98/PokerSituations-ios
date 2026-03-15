//
//  LearningView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI
import Firebase

struct LearningView: View {
    @State private var selectedSection: LearningSection?
    @State private var viewStartTime = Date()
    @State private var isShowingSideMenu = false
    @StateObject private var router = NavigationRouter.shared
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, Color(hex: "#0B1220")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    header
                    
                    // Sections grid
                    VStack(spacing: 14) {
                        HStack(spacing: 14) {
                            LearningSectionCard(
                                icon: "lightbulb.fill",
                                title: L10n.learningTipsTitle,
                                subtitle: L10n.learningTipsSubtitle,
                                color: Color(hex: "#F5A623")
                            ) { 
                                Analytics.logEvent("learning_tips_accessed", parameters: ["source": "main_card"])
                                DispatchQueue.main.async {
                                    self.selectedSection = .tips 
                                }
                            }
                            
                            LearningSectionCard(
                                icon: "tablecells.fill",
                                title: L10n.learningRangesTitle,
                                subtitle: L10n.learningRangesSubtitle,
                                color: Color(hex: "#00C896")
                            ) { 
                                Analytics.logEvent("learning_ranges_accessed", parameters: ["source": "main_card"])
                                DispatchQueue.main.async {
                                    self.selectedSection = .rangeTables 
                                }
                            }
                        }
                        
                        HStack(spacing: 14) {
                            LearningSectionCard(
                                icon: "book.fill",
                                title: L10n.learningGlossaryTitle,
                                subtitle: L10n.learningGlossarySubtitle,
                                color: Color(hex: "#E74C3C")
                            ) { 
                                Analytics.logEvent("learning_glossary_accessed", parameters: ["source": "main_card"])
                                DispatchQueue.main.async {
                                    self.selectedSection = .glossary 
                                }
                            }
                            
                            Color.clear
                                .frame(maxWidth: .infinity)
                        }
                    }
                    
                    // Quick tips preview
                    quickTipsSection
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
        .fullScreenCover(item: $selectedSection) { section in
            switch section {
            case .tips:
                PokerTipsView(onViewComplete: trackLearningSectionCompletion)
            case .rangeTables:
                HandRangeTablesView(onViewComplete: trackLearningSectionCompletion)
            case .glossary:
                GlossaryView(onViewComplete: trackLearningSectionCompletion)
            }
        }
        .overlay(
            SideMenuView(isShowing: $isShowingSideMenu) { item in
                handleSideMenuSelection(item)
            }
            .ignoresSafeArea()
        )
        .onDisappear {
            let timeSpent = Date().timeIntervalSince(viewStartTime)
            Analytics.logEvent("learning_main_view_duration", parameters: [
                "time_seconds": Int(timeSpent),
                "sections_accessed": selectedSection != nil ? 1 : 0
            ])
        }
    }
    
    // MARK: - Analytics Helper
    
    private func trackLearningSectionCompletion(section: LearningSection, timeSpent: TimeInterval) {
        Analytics.logEvent("learning_section_completed", parameters: [
            "section": section.rawValue,
            "time_seconds": Int(timeSpent)
        ])
    }

    private func handleSideMenuSelection(_ item: SideMenuView.MenuItem) {
        switch item {
        case .practice:
            router.currentSection = .practice
        case .statistics:
            router.currentSection = .stats
        case .learning:
            break
        case .profile:
            router.currentSection = .profile
        case .settings:
            router.currentSection = .settings
        }
    }
    
    // MARK: - Header
    
    private var header: some View {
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
    }
    
    // MARK: - Quick Tips
    
    private var quickTipsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(L10n.learningQuickTip)
                .font(.system(size: 11, weight: .bold))
                .tracking(2)
                .foregroundColor(Color(hex: "#F5A623"))
            
            let tips = PokerTip.quickTips
            let randomTip = tips[Int.random(in: 0..<tips.count)]
            
            VStack(alignment: .leading, spacing: 10) {
                Text(randomTip.title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                
                Text(randomTip.content)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white.opacity(0.05))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(Color(hex: "#F5A623").opacity(0.15), lineWidth: 1)
                    )
            )
        }
    }
}

// MARK: - Learning Section Enum

enum LearningSection: String, Identifiable {
    case tips, rangeTables, glossary
    var id: String { rawValue }
}

// MARK: - Section Card

struct LearningSectionCard: View {
    let icon: String
    let title: String
    let subtitle: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 22))
                    .foregroundColor(color)
                    .frame(width: 44, height: 44)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(color.opacity(0.12))
                    )
                
                Text(title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.white)
                
                Text(subtitle)
                    .font(.system(size: 11))
                    .foregroundColor(.white.opacity(0.4))
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white.opacity(0.04))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(color.opacity(0.1), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}
