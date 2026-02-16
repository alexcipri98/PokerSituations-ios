//
//  StatsView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI

struct StatsView: View {
    @StateObject private var viewModel = StatsViewModel()
    @Environment(\.dismiss) private var dismiss
    @State private var showMistakes = false
    @State private var selectedPosition: Position?
    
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
    }
    
    // MARK: - Header
    
    private var header: some View {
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
                Text(L10n.statsTitle)
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(.white)
                
                Text(L10n.statsSubtitle)
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(1.5)
                    .foregroundColor(.white.opacity(0.4))
            }
            
            Spacer()
        }
        .padding(.top, 8)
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
            
            Text(viewModel.globalTier.rawValue)
                .font(.system(size: 13, weight: .bold))
                .tracking(2)
                .foregroundColor(tierColor(viewModel.globalTier))
            
            Text(L10n.statsSituationsPlayed(viewModel.globalStat.total))
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.4))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 28)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .strokeBorder(tierColor(viewModel.globalTier).opacity(0.2), lineWidth: 1)
                )
        )
    }
    
    // MARK: - Mistakes Button
    
    private var mistakesButton: some View {
        Button(action: { showMistakes = true }) {
            HStack(spacing: 12) {
                Image(systemName: "arrow.counterclockwise")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(Color(hex: "#E74C3C"))
                    .frame(width: 40, height: 40)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color(hex: "#E74C3C").opacity(0.12))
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
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white.opacity(0.04))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(Color(hex: "#E74C3C").opacity(0.15), lineWidth: 1)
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
                    .foregroundColor(Color(hex: "#00C896"))
                
                Text(L10n.statsCoachTitle)
                    .font(.system(size: 11, weight: .bold))
                    .tracking(2)
                    .foregroundColor(Color(hex: "#00C896"))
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
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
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
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.white.opacity(0.06), lineWidth: 1)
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
