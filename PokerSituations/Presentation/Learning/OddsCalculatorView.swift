//
//  OddsCalculatorView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI
import Combine

struct OddsCalculatorView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel = OddsCalculatorViewModel()
    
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
                    
                    // Pot size input
                    inputSection(
                        title: L10n.calcPotSize,
                        icon: "dollarsign.circle.fill",
                        value: $viewModel.potSize,
                        placeholder: L10n.calcPotPlaceholder,
                        color: Color(hex: "#00C896")
                    )
                    
                    // Bet to call
                    inputSection(
                        title: L10n.calcBetToCall,
                        icon: "arrow.right.circle.fill",
                        value: $viewModel.betToCall,
                        placeholder: L10n.calcBetPlaceholder,
                        color: Color(hex: "#F5A623")
                    )
                    
                    // Outs
                    inputSection(
                        title: L10n.calcOutsLabel,
                        icon: "suit.spade.fill",
                        value: $viewModel.outs,
                        placeholder: L10n.calcOutsPlaceholder,
                        color: Color(hex: "#5B7FFF")
                    )
                    
                    // Results
                    if viewModel.hasInput {
                        resultsCard
                    }
                    
                    // Outs reference
                    outsReferenceCard
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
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
                Text(L10n.calcTitle)
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(.white)
                
                Text(L10n.calcSubtitle)
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(1.5)
                    .foregroundColor(.white.opacity(0.4))
            }
            
            Spacer()
        }
        .padding(.top, 8)
    }
    
    // MARK: - Input Section
    
    private func inputSection(
        title: String,
        icon: String,
        value: Binding<String>,
        placeholder: String,
        color: Color
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 12))
                    .foregroundColor(color)
                
                Text(title)
                    .font(.system(size: 11, weight: .bold))
                    .tracking(1.5)
                    .foregroundColor(color)
            }
            
            TextField(placeholder, text: value)
                .keyboardType(.decimalPad)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color.white.opacity(0.05))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .strokeBorder(color.opacity(0.2), lineWidth: 1)
                        )
                )
        }
    }
    
    // MARK: - Results
    
    private var resultsCard: some View {
        VStack(spacing: 16) {
            Text(L10n.calcResults)
                .font(.system(size: 11, weight: .bold))
                .tracking(2)
                .foregroundColor(.white.opacity(0.4))
            
            HStack(spacing: 20) {
                resultItem(
                    label: L10n.calcPotOdds,
                    value: viewModel.potOddsText,
                    color: Color(hex: "#00C896")
                )
                
                resultItem(
                    label: L10n.calcRequiredEquity,
                    value: viewModel.requiredEquityText,
                    color: Color(hex: "#F5A623")
                )
                
                resultItem(
                    label: L10n.calcOutsEquity,
                    value: viewModel.outsEquityText,
                    color: Color(hex: "#5B7FFF")
                )
            }
            
            // Decision
            if let decision = viewModel.decision {
                HStack(spacing: 8) {
                    Image(systemName: decision.isCall ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .font(.system(size: 16))
                    
                    Text(decision.text)
                        .font(.system(size: 14, weight: .bold))
                }
                .foregroundColor(decision.isCall ? Color(hex: "#00C896") : Color(hex: "#E74C3C"))
                .padding(.top, 4)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
                )
        )
        .animation(.easeInOut(duration: 0.3), value: viewModel.potOddsText)
    }
    
    private func resultItem(label: String, value: String, color: Color) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 20, weight: .black))
                .foregroundColor(color)
            
            Text(label)
                .font(.system(size: 10, weight: .semibold))
                .foregroundColor(.white.opacity(0.4))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }
    
    // MARK: - Outs Reference
    
    private var outsReferenceCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(L10n.calcOutsReference)
                .font(.system(size: 11, weight: .bold))
                .tracking(2)
                .foregroundColor(.white.opacity(0.4))
            
            VStack(spacing: 8) {
                outsRow(L10n.calcFlushDraw, "9 outs")
                outsRow(L10n.calcOESD, "8 outs")
                outsRow(L10n.calcGutshot, "4 outs")
                outsRow(L10n.calcOvercards, "6 outs")
                outsRow(L10n.calcSet, "2 outs")
                outsRow(L10n.calcComboDraw, "15 outs")
            }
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
    
    private func outsRow(_ name: String, _ value: String) -> some View {
        HStack {
            Text(name)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.6))
            Spacer()
            Text(value)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(Color(hex: "#5B7FFF"))
        }
    }
}

// MARK: - ViewModel

struct CalcDecision {
    let isCall: Bool
    let text: String
}

final class OddsCalculatorViewModel: ObservableObject {
    @Published var potSize: String = ""
    @Published var betToCall: String = ""
    @Published var outs: String = ""
    
    var hasInput: Bool {
        pot > 0 || bet > 0 || outsCount > 0
    }
    
    private var pot: Double { Double(potSize) ?? 0 }
    private var bet: Double { Double(betToCall) ?? 0 }
    private var outsCount: Double { Double(outs) ?? 0 }
    
    var potOddsText: String {
        guard pot > 0 && bet > 0 else { return "—" }
        let ratio = pot / bet
        return String(format: "%.1f:1", ratio)
    }
    
    var requiredEquityText: String {
        guard pot > 0 && bet > 0 else { return "—" }
        let equity = bet / (pot + bet) * 100
        return String(format: "%.0f%%", equity)
    }
    
    var outsEquityText: String {
        guard outsCount > 0 else { return "—" }
        // Rule of 2 and 4 (turn only = x2, turn+river = x4)
        let equity = min(outsCount * 2, 100)
        return String(format: "%.0f%%", equity)
    }
    
    var decision: CalcDecision? {
        guard pot > 0 && bet > 0 && outsCount > 0 else { return nil }
        let requiredEquity = bet / (pot + bet) * 100
        let currentEquity = min(outsCount * 2, 100)
        
        if currentEquity >= requiredEquity {
            return CalcDecision(isCall: true, text: L10n.calcCallEV)
        } else {
            return CalcDecision(isCall: false, text: L10n.calcFoldEV)
        }
    }
}
