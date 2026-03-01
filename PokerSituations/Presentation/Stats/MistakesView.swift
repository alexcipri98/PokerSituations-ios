//
//  MistakesView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI

struct MistakesView: View {
    @StateObject private var viewModel = MistakesViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, Color(hex: "#0B1220")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 0) {
                header
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
                
                if viewModel.mistakes.isEmpty && viewModel.filterPosition == nil {
                    emptyState
                } else {
                    filtersBar
                        .padding(.horizontal, 20)
                        .padding(.top, 16)
                    
                    if viewModel.mistakes.isEmpty {
                        emptyState
                    } else {
                        mistakesList
                    }
                    
                    Spacer()
                    
                    tipBanner
                        .padding(.horizontal, 20)
                        .padding(.bottom, 24)
                }
            }
        }
        .onAppear { viewModel.refresh() }
        .fullScreenCover(item: $viewModel.retrySituation, onDismiss: {
            viewModel.refresh()
        }) { situation in
            RetrySituationView(situation: situation)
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
                Text(L10n.mistakesTitle)
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(PokerColors.incorrectRed)
                
                Text(L10n.mistakesSubtitle)
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(1.5)
                    .foregroundColor(.white.opacity(0.4))
            }
            
            Spacer()
        }
    }
    
    // MARK: - Filters Bar
    
    private var filtersBar: some View {
        VStack(spacing: 12) {
            // Position filter chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    FilterChip(
                        label: L10n.mistakesFilterAll,
                        isSelected: viewModel.filterPosition == nil
                    ) {
                        viewModel.filterPosition = nil
                        viewModel.applyFilterAndSort()
                    }
                    
                    ForEach(viewModel.availablePositions) { position in
                        FilterChip(
                            label: position.rawValue,
                            isSelected: viewModel.filterPosition == position
                        ) {
                            viewModel.filterPosition = position
                            viewModel.applyFilterAndSort()
                        }
                    }
                }
            }
            
            // Sort options
            HStack(spacing: 8) {
                SortChip(
                    label: L10n.mistakesSortDate,
                    isSelected: viewModel.sortOption == .date,
                    ascending: viewModel.sortOption == .date ? viewModel.sortAscending : nil
                ) {
                    viewModel.toggleSort(.date)
                }
                SortChip(
                    label: L10n.mistakesSortPosition,
                    isSelected: viewModel.sortOption == .position,
                    ascending: viewModel.sortOption == .position ? viewModel.sortAscending : nil
                ) {
                    viewModel.toggleSort(.position)
                }
                SortChip(
                    label: L10n.mistakesSortDifficulty,
                    isSelected: viewModel.sortOption == .difficulty,
                    ascending: viewModel.sortOption == .difficulty ? viewModel.sortAscending : nil
                ) {
                    viewModel.toggleSort(.difficulty)
                }
                Spacer()
            }
        }
    }
    
    // MARK: - Mistakes List
    
    private var mistakesList: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 12) {
                ForEach(viewModel.mistakes) { mistake in
                    MistakeRow(
                        mistake: mistake,
                        heroCards: viewModel.heroCards(for: mistake.situationID),
                        failCount: viewModel.failCount(for: mistake.situationID),
                        onRetry: { viewModel.retry(mistake) }
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
        }
    }
    
    // MARK: - Empty State
    
    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer()
            
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 48))
                .foregroundColor(Color(hex: "#00C896").opacity(0.3))
            
            Text(L10n.mistakesEmptyTitle)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white.opacity(0.5))
            
            Text(L10n.mistakesEmptySubtitle)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.3))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
    }
    
    // MARK: - Tip Banner
    
    private var tipBanner: some View {
        HStack(spacing: 12) {
            Image(systemName: "info.circle.fill")
                .font(.system(size: 16))
                .foregroundColor(Color(hex: "#5B7FFF").opacity(0.7))
            
            Text(L10n.mistakesTip)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.white.opacity(0.6))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color(hex: "#5B7FFF").opacity(0.08))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .strokeBorder(Color(hex: "#5B7FFF").opacity(0.2), lineWidth: 1)
                )
        )
    }
}

// MARK: - Mistake Row

struct MistakeRow: View {
    let mistake: SituationResult
    let heroCards: [String]
    let failCount: Int
    let onRetry: () -> Void
    
    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: mistake.date)
    }
    
    private var formattedCards: String {
        heroCards.map { card in
            guard card.count >= 2 else { return card }
            let rank = String(card.dropLast())
            let suit = card.last.map(String.init) ?? ""
            let suitSymbol: String
            switch suit.lowercased() {
            case "h": suitSymbol = "♥"
            case "s": suitSymbol = "♠"
            case "d": suitSymbol = "♦"
            case "c": suitSymbol = "♣"
            default: suitSymbol = suit
            }
            return rank + suitSymbol
        }.joined(separator: " ")
    }
    
    var body: some View {
        Button(action: onRetry) {
            HStack(spacing: 14) {
                // Position badge
                Text(mistake.heroPosition.rawValue)
                    .font(.system(size: 13, weight: .black))
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(PokerColors.incorrectRed.opacity(0.2))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .strokeBorder(PokerColors.incorrectRed.opacity(0.4), lineWidth: 1)
                            )
                    )
                
                // Info
                VStack(alignment: .leading, spacing: 3) {
                    HStack(spacing: 6) {
                        Text(heroCards.isEmpty ? mistake.heroPosition.rawValue : formattedCards)
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                        
                        if failCount > 1 {
                            Text(L10n.mistakesFailCount(failCount))
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(PokerColors.incorrectRed.opacity(0.9))
                        }
                    }
                    
                    Text(formattedDate)
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.4))
                }
                
                Spacer()
                
                // Difficulty bars
                DifficultyBars(difficulty: mistake.difficulty)
                
                // Arrow
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.white.opacity(0.3))
            }
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: 28)
                    .fill(
                        LinearGradient(
                            colors: [PokerColors.incorrectRed.opacity(0.18), PokerColors.incorrectRed.opacity(0.05)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 28)
                            .strokeBorder(PokerColors.incorrectRed.opacity(0.25), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Filter Chip

struct FilterChip: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(isSelected ? .black : .white.opacity(0.5))
                .padding(.horizontal, 14)
                .padding(.vertical, 7)
                .background(
                    Capsule()
                        .fill(isSelected ? PokerColors.incorrectRed : Color.white.opacity(0.08))
                )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Sort Chip

struct SortChip: View {
    let label: String
    let isSelected: Bool
    var ascending: Bool? = nil
    let action: () -> Void
    
    private var arrowIcon: String {
        guard let ascending, isSelected else { return "arrow.up.arrow.down" }
        return ascending ? "arrow.up" : "arrow.down"
    }
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(systemName: arrowIcon)
                    .font(.system(size: 9, weight: .bold))
                
                Text(label)
                    .font(.system(size: 11, weight: .semibold))
            }
            .foregroundColor(isSelected ? .white : .white.opacity(0.35))
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(isSelected ? Color.white.opacity(0.12) : Color.clear)
                    .overlay(
                        Capsule()
                            .strokeBorder(Color.white.opacity(isSelected ? 0.2 : 0.08), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Difficulty Bars

struct DifficultyBars: View {
    let difficulty: Difficulty
    
    private var level: Int {
        switch difficulty {
        case .easy: return 1
        case .medium: return 2
        case .hard: return 3
        }
    }
    
    var body: some View {
        HStack(alignment: .bottom, spacing: 2) {
            RoundedRectangle(cornerRadius: 1.5)
                .fill(level >= 1 ? Color(hex: "#00C896") : Color.white.opacity(0.15))
                .frame(width: 4, height: 8)
            
            RoundedRectangle(cornerRadius: 1.5)
                .fill(level >= 2 ? Color(hex: "#F5A623") : Color.white.opacity(0.15))
                .frame(width: 4, height: 13)
            
            RoundedRectangle(cornerRadius: 1.5)
                .fill(level >= 3 ? PokerColors.incorrectRed : Color.white.opacity(0.15))
                .frame(width: 4, height: 18)
        }
    }
}
