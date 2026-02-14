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
        HStack(spacing: 12) {
            ForEach(actions, id: \.type) { action in
                Button {
                    onAction(action.type)
                } label: {
                    Text(title(for: action.type))
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(background(for: action.type))
                        .cornerRadius(16)
                }
            }
        }
    }

    // MARK: - Helpers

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
            return Color(hex: "#1E2430")
        case .call:
            return Color(hex: "#00C27A")
        case .raise, .bet:
            return Color(hex: "#E6003A")
        case .allIn:
            return Color(hex: "#E6003A")
        }
    }
}
