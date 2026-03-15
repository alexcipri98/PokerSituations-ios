//
//  StatsView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI

struct StatsView: View {
    @StateObject private var viewModel = StatsViewModel()
    @State private var showMistakes = false
    @State private var selectedPosition: Position?
    @State private var showPositions = false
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
                    
                    if viewModel.hasData {
                        globalScoreCard
                        mistakesButton
                        coachFeedbackCard
                        positionSection
                    } else {
                        emptyState
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
        .onAppear { viewModel.refresh() }
        .fullScreenCover(isPresented: $showMistakes) {
            MistakesView()
        }
        .fullScreenCover(item: $selectedPosition) { position in
            PositionHistoryView(position: position)
        }
        .overlay(
            SideMenuView(isShowing: $isShowingSideMenu) { item in
                handleSideMenuSelection(item)
            }
            .ignoresSafeArea()
        )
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

    private func handleSideMenuSelection(_ item: SideMenuView.MenuItem) {
        switch item {
        case .practice:
            router.currentSection = .practice
        case .statistics:
            break
        case .learning:
            router.currentSection = .learning
        case .profile:
            router.currentSection = .profile
        case .settings:
            router.currentSection = .settings
        }
    }
    
    // MARK: - Global Score
    
    private var globalScoreCard: some View {
        VStack(spacing: 12) {
            Text(L10n.statsGlobalScore)
                .font(.system(size: 11, weight: .bold))
                .tracking(2)
                .foregroundColor(.white.opacity(0.5))
            
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text("\(viewModel.globalStat.accuracyPercent)")
                    .font(.system(size: 64, weight: .black))
                    .foregroundColor(tierColor(viewModel.globalTier))
                
                Text("%")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(tierColor(viewModel.globalTier).opacity(0.7))
            }
            
            Text(globalTierLabel)
                .font(.system(size: 13, weight: .bold))
                .tracking(2)
                .foregroundColor(tierColor(viewModel.globalTier))
            
            Text(L10n.statsSituationsPlayed(viewModel.globalStat.total))
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.4))
            
            // Divider
            Rectangle()
                .fill(Color.white.opacity(0.06))
                .frame(height: 1)
                .padding(.horizontal, 20)
            
            // Show/Hide positions toggle
            Button {
                withAnimation(.easeInOut(duration: 0.3)) {
                    showPositions.toggle()
                }
            } label: {
                HStack(spacing: 6) {
                    Text(showPositions ? L10n.statsHidePositions : L10n.statsShowPositions)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.white.opacity(0.5))
                    
                    Image(systemName: showPositions ? "chevron.up" : "chevron.down")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.white.opacity(0.5))
                }
            }
            .buttonStyle(.plain)
            
            // Position circles grid
            if showPositions {
                let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 4)
                
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(Position.allCases) { position in
                        let stat = viewModel.positionStatMap[position]
                        PositionCircle(position: position, stat: stat)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 4)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 28)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(
                    LinearGradient(
                        colors: [Color(hex: "#F5A623").opacity(0.12), Color(hex: "#F5A623").opacity(0.03)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .strokeBorder(Color(hex: "#F5A623").opacity(0.25), lineWidth: 1)
                )
        )
    }
    
    // MARK: - Mistakes Button
    
    private var mistakesButton: some View {
        Button(action: { showMistakes = true }) {
            HStack(spacing: 12) {
                Image(systemName: "exclamationmark.circle.fill")
                    .font(.system(size: 22))
                    .foregroundColor(Color(hex: "#F5A623"))
                    .frame(width: 40, height: 40)
                    .background(
                        Circle()
                            .fill(Color(hex: "#F5A623").opacity(0.12))
                    )
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(L10n.statsMistakesButton)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text(L10n.statsMistakesSubtitle)
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.4))
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.white.opacity(0.3))
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 28)
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: "#F5A623").opacity(0.14), Color(hex: "#F5A623").opacity(0.04)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 28)
                            .strokeBorder(Color(hex: "#F5A623").opacity(0.2), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
    
    // MARK: - Coach Feedback
    
    private var coachFeedbackCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 8) {
                Image(systemName: "sparkles")
                    .font(.system(size: 14))
                    .foregroundColor(Color(hex: "#7B61FF"))
                
                Text(L10n.statsCoachTitle)
                    .font(.system(size: 11, weight: .bold))
                    .tracking(2)
                    .foregroundColor(Color(hex: "#7B61FF"))
            }
            
            Text(viewModel.coachFeedback)
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(.white.opacity(0.8))
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(
                    LinearGradient(
                        colors: [Color(hex: "#7B61FF").opacity(0.14), Color(hex: "#7B61FF").opacity(0.04)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .strokeBorder(Color(hex: "#7B61FF").opacity(0.2), lineWidth: 1)
                )
        )
    }
    
    // MARK: - Position Section
    
    private var positionSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(L10n.statsPositionTitle)
                .font(.system(size: 11, weight: .bold))
                .tracking(2)
                .foregroundColor(.white.opacity(0.4))
                .padding(.top, 4)
            
            ForEach(viewModel.positionStats) { row in
                Button {
                    selectedPosition = row.position
                } label: {
                    PositionStatCard(row: row)
                }
                .buttonStyle(.plain)
            }
        }
    }
    
    // MARK: - Empty State
    
    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "chart.bar.fill")
                .font(.system(size: 48))
                .foregroundColor(.white.opacity(0.15))
            
            Text(L10n.statsEmptyTitle)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white.opacity(0.5))
            
            Text(L10n.statsEmptySubtitle)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.3))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 60)
    }
    
    // MARK: - Helpers
    
    private var globalTierLabel: String {
        let percent = viewModel.globalStat.accuracyPercent
        if percent >= 65 { return L10n.statsTierExcellent }
        if percent >= 35 { return L10n.statsTierGood }
        return L10n.statsTierImprovable
    }
    
    private func tierColor(_ tier: StatTier) -> Color {
        switch tier {
        case .elite: return Color(hex: "#00C896")
        case .solid: return Color(hex: "#00C896")
        case .good: return Color(hex: "#F5A623")
        case .average: return Color(hex: "#F5A623")
        case .weak: return Color(hex: "#E74C3C")
        }
    }
}

// MARK: - Position Circle

struct PositionCircle: View {
    let position: Position
    let stat: PositionStat?
    
    private var accuracy: Double {
        stat?.accuracy ?? 0
    }
    
    private var hasData: Bool {
        (stat?.total ?? 0) > 0
    }
    
    private var ringColor: Color {
        guard hasData else { return Color.white.opacity(0.15) }
        let percent = stat?.accuracyPercent ?? 0
        if percent >= 65 { return Color(hex: "#00C896") }
        if percent >= 35 { return Color(hex: "#F5A623") }
        return Color(hex: "#E74C3C")
    }
    
    var body: some View {
        ZStack {
            // Background ring
            Circle()
                .stroke(Color.white.opacity(0.08), lineWidth: 4)
                .frame(width: 52, height: 52)
            
            // Progress ring
            Circle()
                .trim(from: 0, to: hasData ? accuracy : 0)
                .stroke(ringColor, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                .frame(width: 52, height: 52)
                .rotationEffect(.degrees(-90))
            
            Text(position.rawValue)
                .font(.system(size: 11, weight: .bold))
                .foregroundColor(hasData ? .white : .white.opacity(0.3))
        }
    }
}

// MARK: - Position Stat Card

struct PositionStatCard: View {
    let row: PositionStatRow
    
    var body: some View {
        HStack(spacing: 16) {
            // Position badge
            Text(row.label)
                .font(.system(size: 13, weight: .black))
                .foregroundColor(.white)
                .frame(width: 48, height: 48)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white.opacity(0.1))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .strokeBorder(cardColor.opacity(0.3), lineWidth: 1)
                        )
                )
            
            // Info + progress bar
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(row.tier.rawValue)
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text(L10n.statsSituationsCount(row.stat.total))
                            .font(.system(size: 11))
                            .foregroundColor(.white.opacity(0.4))
                    }
                    
                    Spacer()
                    
                    Text("\(row.stat.accuracyPercent)%")
                        .font(.system(size: 26, weight: .black))
                        .foregroundColor(cardColor)
                    
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white.opacity(0.2))
                }
                
                // Progress bar
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 3)
                            .fill(Color.white.opacity(0.08))
                            .frame(height: 5)
                        
                        RoundedRectangle(cornerRadius: 3)
                            .fill(cardColor)
                            .frame(width: geo.size.width * CGFloat(row.stat.accuracy), height: 5)
                    }
                }
                .frame(height: 5)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 28)
                .fill(
                    LinearGradient(
                        colors: [cardColor.opacity(0.14), cardColor.opacity(0.03)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 28)
                        .strokeBorder(cardColor.opacity(0.2), lineWidth: 1)
                )
        )
    }
    
    private var cardColor: Color {
        switch row.tier {
        case .elite: return Color(hex: "#00C896")
        case .solid: return Color(hex: "#00C896")
        case .good: return Color(hex: "#F5A623")
        case .average: return Color(hex: "#F5A623")
        case .weak: return Color(hex: "#E74C3C")
        }
    }
}
