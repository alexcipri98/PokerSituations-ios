import SwiftUI

struct PlayerSeatView: View {
    let seat: SeatModel

    var body: some View {
        VStack(spacing: 4) {
            if seat.isHero {
                Text(L10n.you)
                    .font(.caption2)
                    .fontWeight(.bold)
                    .foregroundColor(.green)
            }
            Image(systemName: seat.isHero ? "person.crop.circle.fill.badge.checkmark" : "person.circle.fill")
                .foregroundColor(iconColor)
                .scaleEffect(seat.isHero ? 1.15 : 1.0)

            Text(seat.position.rawValue)
                .font(.caption)
                .foregroundColor(.white)
            if let stack = seat.stack {
                Text("\(stack, specifier: "%.1f")bb")
                    .font(.caption2)
                    .foregroundColor(.gray)
            }

            actionBadge
        }
        .padding(8)
        .background(background)
        .cornerRadius(12)
        .overlay(
            [.bet, .raise, .call].contains(seat.action?.action) == true
                ? RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.orange, lineWidth: 1.5)
                : nil
        )
        .opacity(seat.isHero ? 1.0 : (seat.action?.action == .fold ? 0.35 : 0.85))
    }

    // MARK: - Action badge

    @ViewBuilder
    private var actionBadge: some View {
        if let action = seat.action {
            switch action.action {
            case .fold:
                Text(L10n.actionFold)
                    .font(.caption2)
                    .foregroundColor(.gray)

            case .raise:
                Text(aggressionLabel)
                    .font(.caption2)
                    .foregroundColor(badgeColor)

            case .call:
                Text(L10n.actionCall)
                    .font(.caption2)
                    .foregroundColor(.green)

            default:
                EmptyView()
            }
        }
    }

    // MARK: - Styling helpers

    private var iconColor: Color {
        if seat.isHero {
            return .green
        }
        if seat.action?.action == .fold {
            return .gray
        }
        return .white
    }

    private var background: Color {
        if seat.isHero {
            return Color.green.opacity(0.35)
        }

        if seat.isLastAggressor {
            return Color.orange.opacity(0.12)
        }

        if seat.aggressionType == .threeBet {
            return Color.red.opacity(0.10)
        }
        return Color.black.opacity(0.3)
    }

    private var aggressionLabel: String {
        switch seat.aggressionType {
        case .open: return L10n.actionOpen
        case .threeBet: return L10n.action3Bet
        case .fourBet: return L10n.action4Bet
        case .reRaise: return L10n.actionReRaise
        default: return ""
        }
    }

    private var badgeColor: Color {
        switch seat.aggressionType {
        case .open:
            return .orange
        case .threeBet:
            return .red   // más agresivo
        case .fourBet:
            return .purple
        case .reRaise:
            return .pink
        default:
            return .clear
        }
    }
}
