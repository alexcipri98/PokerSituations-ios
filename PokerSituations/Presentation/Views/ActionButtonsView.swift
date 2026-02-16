//
//  ActionButtonsView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI

struct ActionButtonsView: View {
    let actions: [AvailableAction]
    let onAction: (ActionType) -> Void

    var body: some View {
        HStack(spacing: 10) {
            ForEach(actions, id: \.type) { action in
                Button {
                    onAction(action.type)
                } label: {
                    Text(label(for: action))
                        .font(.system(size: 15, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(background(for: action.type))
                        .cornerRadius(14)
                }
            }
        }
    }

    // MARK: - Helpers

    private func label(for action: AvailableAction) -> String {
        let base = title(for: action.type)
        if let cost = action.costBB, action.type == .call {
            let formatted = cost == cost.rounded() ? String(format: "%.0f", cost) : String(format: "%.1f", cost)
            return "\(base) \(formatted)bb"
        }
        return base
    }

    private func title(for type: ActionType) -> String {
        switch type {
        case .fold:
            return L10n.actionFold
        case .call:
            return L10n.actionCall
        case .raise:
            return L10n.actionRaise
        case .bet:
            return L10n.actionBet
        case .allIn:
            return L10n.actionAllIn
        }
    }

    private func background(for type: ActionType) -> Color {
        switch type {
        case .fold:
            return Color(hex: 0x2A2E38)
        case .call:
            return PokerColors.actionCallLight
        case .raise, .bet:
            return PokerColors.actionOpen
        case .allIn:
            return PokerColors.incorrectRed
        }
    }
}
