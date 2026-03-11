//
//  PokerTableView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI

struct PokerTableView: View {
    let situation: PokerSituation
    @State private var animateRaise = false
    var body: some View {
        GeometryReader { geo in
            let tableWidth = geo.size.width - 20
            let tableHeight = tableWidth * 1.2   // poker-table aspect ratio

            ZStack {
                ZStack {
                    // Base table (dark ellipse)
                    Ellipse()
                        .fill(PokerColors.feltEdge)
                        .frame(width: tableWidth, height: tableHeight)

                    // Outer glow stroke
                    Ellipse()
                        .stroke(
                            LinearGradient(
                                colors: [
                                    PokerColors.feltBorderRing.opacity(0.6),
                                    PokerColors.feltShadow.opacity(0.3)
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            ),
                            lineWidth: 2.5
                        )
                        .frame(width: tableWidth * 0.97,
                               height: tableHeight * 0.95)

                    // Inner felt
                    Ellipse()
                        .fill(
                            RadialGradient(
                                colors: [
                                    PokerColors.feltCenter,
                                    PokerColors.feltMid,
                                    PokerColors.feltEdge
                                ],
                                center: .center,
                                startRadius: 10,
                                endRadius: tableWidth * 0.55
                            )
                        )
                        .frame(width: tableWidth * 0.92,
                               height: tableHeight * 0.88)
                }

                ForEach(seats(), id: \.position) { seat in
                    let seatPoint = position(for: seat.position,
                                              in: CGSize(width: tableWidth,
                                                         height: tableHeight))

                    PlayerSeatView(
                        seat: seat,
                        holeCards: seat.isHero ? situation.hero.holeCards : nil
                    )
                    .position(seatPoint)

                    if let amount = chipAmount(for: seat) {
                        let center = CGPoint(x: tableWidth / 2, y: tableHeight / 2)

                        let dx = center.x - seatPoint.x
                        let dy = center.y - seatPoint.y

                        let length = max(sqrt(dx * dx + dy * dy), 1)
                        let ux = dx / length
                        let uy = dy / length

                        let offset: CGFloat = 68

                        BetChipView(amount: amount)
                            .position(
                                x: seatPoint.x + ux * offset,
                                y: seatPoint.y + uy * offset
                            )
                    }
                }

                VStack(spacing: 4) {
                    Text(L10n.pot)
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(PokerColors.textSecondary)

                    HStack(spacing: 5) {
                        Circle()
                            .fill(PokerColors.potChipGreen)
                            .frame(width: 8, height: 8)

                        Text("\(situation.pot.currentSizeBB, specifier: "%.1f") bb")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(PokerColors.textPrimary)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(PokerColors.glassBackground)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(PokerColors.glassBorder, lineWidth: 1)
                )
                .scaleEffect(animateRaise ? 1.0 : 0.85)
                .opacity(animateRaise ? 1 : 0)
            }
            .frame(width: tableWidth, height: tableHeight)
            .position(
                x: geo.size.width / 2,
                y: tableHeight / 2 + 30
            )
        }
        .frame(height: 380)
        .onAppear {
            if lastAggressor() != nil {
                withAnimation(.easeOut(duration: 0.8)) {
                    animateRaise = true
                }
            }
        }
    }

    func seats() -> [SeatModel] {
        let lastAgg = lastAggressor()

        return Position.allCases.map { pos in
            let action = situation.preflopAction.first { $0.position == pos }
            let stack: Double? =
            situation.stack(for: pos)
            return SeatModel(
                position: pos,
                stack: stack,
                isHero: pos == situation.hero.position,
                action: action,
                isLastAggressor: pos == lastAgg,
                aggressionType: action.map { aggressionType(for: $0) }
            )
        }
    }

    func lastAggressor() -> Position? {
        let aux = situation.preflopAction
            .reversed()
            .first { action in
                switch action.action {
                case .raise, .bet, .allIn:
                    return true
                default:
                    return false
                }
            }
        return aux?.position
    }

    func position(for position: Position, in size: CGSize) -> CGPoint {
        let center = CGPoint(x: size.width / 2, y: size.height / 2)

        // Elliptical table radii (wider than tall)
        let rx = size.width * 0.42
        let ry = size.height * 0.46

        // Define positions in order around the table (clockwise from bottom)
        let baseAngles: [Position: Double] = [
            .BB: 90,      // Bottom center (hero position)
            .SB: 45,
            .BTN: 0,
            .CO: -45,
            .MP1: -90,    // Top center
            .MP: -135,
            .UTG1: 180,
            .UTG: 135
        ]

        // Calculate hero offset to rotate the table so hero is always at bottom (90°)
        let heroPosition = situation.hero.position
        let heroBaseAngle = baseAngles[heroPosition] ?? 0
        let heroOffset = 90 - heroBaseAngle

        // Get the base angle for the current position
        let baseAngle = baseAngles[position] ?? 0
        
        // Apply the hero offset to rotate the table
        let degrees = baseAngle + heroOffset
        let radians = degrees * .pi / 180

        return CGPoint(
            x: center.x + CoreGraphics.cos(radians) * rx,
            y: center.y + sin(radians) * ry
        )
    }

    func aggressionType(for action: PlayerAction) -> AggressionType {
        let raisesBefore = situation.preflopAction
            .prefix { $0.position != action.position }
            .filter { $0.action == .raise || $0.action == .bet || $0.action == .allIn }
            .count

        switch raisesBefore {
        case 0: return .open
        case 1: return .threeBet
        case 2: return .fourBet
        default: return .reRaise
        }
    }
}

    func chipAmount(for seat: SeatModel) -> Double? {
        if let action = seat.action,
           let amount = action.sizeBB,
           action.action != .fold {
            return amount
        }

        switch seat.position {
        case .SB:
            return 0.5
        case .BB:
            return 1.0
        default:
            return nil
        }
    }
