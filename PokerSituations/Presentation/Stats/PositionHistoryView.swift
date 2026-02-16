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
                
                if viewModel.results.isEmpty {
                    emptyState
                } else {
                    resultsList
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
    
    // MARK: - Results List
    
    private var resultsList: some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: 10) {
                ForEach(viewModel.results) { result in
                    Button {
                        viewModel.retry(result)
                    } label: {
                        HistoryResultRow(result: result)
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
    
    private var dateFormatted: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: result.date)
    }
    
    var body: some View {
        HStack(spacing: 14) {
            // Correct/Incorrect icon
            Image(systemName: result.isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 28))
                .foregroundColor(result.isCorrect ? Color(hex: "#00C896") : Color(hex: "#E74C3C"))
            
            // Info
            VStack(alignment: .leading, spacing: 4) {
                Text(result.situationID)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                    .lineLimit(1)
                
                HStack(spacing: 12) {
                    if !result.isCorrect {
                        Text("\(L10n.historyYouChose): \(result.selectedAction.rawValue.uppercased())")
                            .font(.system(size: 11))
                            .foregroundColor(Color(hex: "#E74C3C").opacity(0.8))
                        
                        Text("\(L10n.historyCorrectWas): \(result.correctAction.rawValue.uppercased())")
                            .font(.system(size: 11))
                            .foregroundColor(Color(hex: "#00C896").opacity(0.8))
                    }
                }
                
                Text(dateFormatted)
                    .font(.system(size: 11))
                    .foregroundColor(.white.opacity(0.3))
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.white.opacity(0.2))
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .strokeBorder(
                            (result.isCorrect ? Color(hex: "#00C896") : Color(hex: "#E74C3C")).opacity(0.12),
                            lineWidth: 1
                        )
                )
        )
    }
}
