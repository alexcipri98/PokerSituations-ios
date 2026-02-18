//
//  PositionHistoryView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 16/2/26.
//

import SwiftUI

struct PositionHistoryView: View {
    @StateObject private var viewModel: PositionHistoryViewModel
    @Environment(\.dismiss) private var dismiss
    
    init(position: Position) {
        _viewModel = StateObject(wrappedValue: PositionHistoryViewModel(position: position))
    }
    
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
                
                if viewModel.results.isEmpty && viewModel.filterCorrect == nil {
                    emptyState
                } else {
                    filtersBar
                        .padding(.horizontal, 20)
                        .padding(.top, 16)
                    
                    if viewModel.results.isEmpty {
                        emptyState
                    } else {
                        resultsList
                    }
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
                Text(viewModel.position.rawValue)
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(.white)
                
                Text(L10n.historySubtitle)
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
            // Result filter chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    FilterChip(
                        label: L10n.historyFilterAll,
                        isSelected: viewModel.filterCorrect == nil
                    ) {
                        viewModel.filterCorrect = nil
                        viewModel.applyFilterAndSort()
                    }
                    
                    FilterChip(
                        label: L10n.historyFilterCorrect,
                        isSelected: viewModel.filterCorrect == true
                    ) {
                        viewModel.filterCorrect = true
                        viewModel.applyFilterAndSort()
                    }
                    
                    FilterChip(
                        label: L10n.historyFilterIncorrect,
                        isSelected: viewModel.filterCorrect == false
                    ) {
                        viewModel.filterCorrect = false
                        viewModel.applyFilterAndSort()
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
    
    // MARK: - Results List
    
    private var resultsList: some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: 10) {
                ForEach(viewModel.results) { result in
                    Button {
                        viewModel.retry(result)
                    } label: {
                        HistoryResultRow(
                            result: result,
                            heroCards: viewModel.heroCards(for: result.situationID)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 40)
        }
    }
    
    // MARK: - Empty State
    
    private var emptyState: some View {
        VStack(spacing: 16) {
            Spacer()
            
            Image(systemName: "clock.arrow.circlepath")
                .font(.system(size: 48))
                .foregroundColor(.white.opacity(0.15))
            
            Text(L10n.historyEmptyTitle)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white.opacity(0.5))
            
            Text(L10n.historyEmptySubtitle)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.3))
                .multilineTextAlignment(.center)
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 20)
    }
}

// MARK: - History Result Row

struct HistoryResultRow: View {
    let result: SituationResult
    let heroCards: [String]
    
    private var dateFormatted: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: result.date)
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
    
    private var rowColor: Color {
        result.isCorrect ? Color(hex: "#00C896") : Color(hex: "#FF4D4D")
    }
    
    var body: some View {
        HStack(spacing: 14) {
            // Result icon badge
            Image(systemName: result.isCorrect ? "checkmark" : "xmark")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(rowColor)
                .frame(width: 44, height: 44)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(rowColor.opacity(0.15))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .strokeBorder(rowColor.opacity(0.3), lineWidth: 1)
                        )
                )
            
            // Info
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Text(heroCards.isEmpty ? result.heroPosition.rawValue : formattedCards)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                    
                    if !result.isCorrect {
                        Text("\(L10n.historyYouChose): \(result.selectedAction.rawValue.uppercased())")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(Color(hex: "#FF4D4D").opacity(0.9))
                    }
                }
                
                Text(dateFormatted)
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.4))
            }
            
            Spacer()
            
            // Difficulty bars
            DifficultyBars(difficulty: result.difficulty)
            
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
                        colors: [rowColor.opacity(0.14), rowColor.opacity(0.03)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 28)
                        .strokeBorder(rowColor.opacity(0.2), lineWidth: 1)
                )
        )
    }
}
