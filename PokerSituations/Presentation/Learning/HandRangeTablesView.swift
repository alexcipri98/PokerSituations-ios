//
//  HandRangeTablesView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI
import Firebase

// MARK: - Hand Range Grid Data

private let ranks = ["A","K","Q","J","T","9","8","7","6","5","4","3","2"]

private func handLabel(row: Int, col: Int) -> String {
    if row == col {
        return "\(ranks[row])\(ranks[col])"       // pocket pair
    } else if col > row {
        return "\(ranks[row])\(ranks[col])s"       // suited (above diagonal)
    } else {
        return "\(ranks[col])\(ranks[row])o"       // offsuit (below diagonal)
    }
}

// MARK: - Position Ranges (hands in range)

struct PositionRange {
    let name: String
    let openHands: Set<String>
    let threeBetHands: Set<String>
}

private let positionRanges: [PositionRange] = [
    PositionRange(
        name: "UTG",
        openHands: Set(["AA","KK","QQ","JJ","TT",
                         "AKs","AQs","AJs","KQs",
                         "AKo"]),
        threeBetHands: Set(["AA","KK","QQ","AKs"])
    ),
    PositionRange(
        name: "MP",
        openHands: Set(["AA","KK","QQ","JJ","TT","99",
                         "AKs","AQs","AJs","ATs","KQs","KJs",
                         "AKo","AQo","AJo"]),
        threeBetHands: Set(["AA","KK","QQ","JJ","AKs","AQs"])
    ),
    PositionRange(
        name: "CO",
        openHands: Set(["AA","KK","QQ","JJ","TT","99","88","77",
                         "AKs","AQs","AJs","ATs","A9s","A8s","A7s","A6s","A5s","A4s","A3s","A2s",
                         "KQs","KJs","KTs","QJs","QTs","JTs",
                         "AKo","AQo","AJo","ATo","KQo"]),
        threeBetHands: Set(["AA","KK","QQ","JJ","TT","AKs","AQs","AJs","KQs","AKo"])
    ),
    PositionRange(
        name: "BTN",
        openHands: Set(["AA","KK","QQ","JJ","TT","99","88","77","66","55",
                         "AKs","AQs","AJs","ATs","A9s","A8s","A7s","A6s","A5s","A4s","A3s","A2s",
                         "KQs","KJs","KTs","K9s","K8s","K7s","K6s","K5s","K4s","K3s","K2s",
                         "QJs","QTs","Q9s","Q8s","Q7s","Q6s","Q5s",
                         "JTs","J9s","J8s","J7s",
                         "T9s","T8s","T7s",
                         "98s","97s","87s",
                         "AKo","AQo","AJo","ATo",
                         "KQo","KJo","KTo",
                         "QJo","QTo","JTo"]),
        threeBetHands: Set(["AA","KK","QQ","JJ","TT","99",
                             "AKs","AQs","AJs","ATs","KQs","KJs",
                             "AKo","AQo"])
    ),
    PositionRange(
        name: "SB",
        openHands: Set(["AA","KK","QQ","JJ","TT","99","88","77","66",
                         "AKs","AQs","AJs","ATs","A9s","A8s","A7s","A6s","A5s","A4s","A3s","A2s",
                         "KQs","KJs","KTs","K9s","K8s","K7s","K6s","K5s","K4s",
                         "QJs","QTs","Q9s","Q8s","Q7s",
                         "JTs","J9s","J8s",
                         "T9s","T8s","98s",
                         "AKo","AQo","AJo","ATo",
                         "KQo","KJo","KTo","QJo"]),
        threeBetHands: Set(["AA","KK","QQ","JJ","TT","99","88",
                             "AKs","AQs","AJs","ATs","A9s",
                             "KQs","KJs",
                             "AKo","AQo","AJo"])
    ),
    PositionRange(
        name: "BB",
        openHands: Set(["AA","KK","QQ","JJ","TT","99","88","77","66","55","44",
                         "AKs","AQs","AJs","ATs","A9s","A8s","A7s","A6s","A5s","A4s","A3s","A2s",
                         "KQs","KJs","KTs","K9s","K8s","K7s","K6s","K5s","K4s","K3s",
                         "QJs","QTs","Q9s","Q8s","Q7s","Q6s",
                         "JTs","J9s","J8s","J7s",
                         "T9s","T8s","T7s",
                         "98s","97s","87s","86s","76s",
                         "AKo","AQo","AJo","ATo","A9o",
                         "KQo","KJo","KTo",
                         "QJo","QTo","JTo"]),
        threeBetHands: Set(["AA","KK","QQ","JJ","TT",
                             "AKs","AQs","AJs",
                             "KQs",
                             "AKo"])
    )
]

// MARK: - Main View

struct HandRangeTablesView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedIndex = 0
    let onViewComplete: ((LearningSection, TimeInterval) -> Void)?
    @State private var viewStartTime = Date()
    @State private var selectedPositionCount = Set<String>()
    
    init(onViewComplete: ((LearningSection, TimeInterval) -> Void)? = nil) {
        self.onViewComplete = onViewComplete
    }

    var body: some View {
        ZStack {
            PokerColors.screenBackground
                .ignoresSafeArea()

            VStack(spacing: 16) {
                header

                // Position picker
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(0..<positionRanges.count, id: \.self) { i in
                            let pos = positionRanges[i]
                            Button {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    selectedIndex = i
                                    selectedPositionCount.insert(positionRanges[i].name)
                                    Analytics.logEvent("learning_ranges_position_selected", parameters: [
                                        "position": positionRanges[i].name,
                                        "total_positions_viewed": selectedPositionCount.count
                                    ])
                                }
                            } label: {
                                Text(pos.name)
                                    .font(.system(size: 13, weight: .bold))
                                    .foregroundColor(selectedIndex == i ? .white : .white.opacity(0.5))
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .background(
                                        RoundedRectangle(cornerRadius: 10)
                                            .fill(selectedIndex == i
                                                  ? PokerColors.accent.opacity(0.25)
                                                  : Color.white.opacity(0.06))
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(selectedIndex == i
                                                    ? PokerColors.accent.opacity(0.5)
                                                    : Color.clear, lineWidth: 1)
                                    )
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }

                // Legend
                HStack(spacing: 16) {
                    legendItem(color: PokerColors.actionCallLight, label: L10n.rangesOpen)
                    legendItem(color: Color(hex: 0xF5A623), label: L10n.ranges3Bet)
                    legendItem(color: Color.white.opacity(0.06), label: "—")
                }
                .padding(.horizontal, 20)

                // 13x13 Grid
                ScrollView(.vertical, showsIndicators: false) {
                    let range = positionRanges[selectedIndex]
                    RangeGridView(range: range)
                        .padding(.horizontal, 8)
                        .padding(.bottom, 40)
                }
            }
        }
        .onDisappear {
            let timeSpent = Date().timeIntervalSince(viewStartTime)
            onViewComplete?(.rangeTables, timeSpent)
            Analytics.logEvent("learning_ranges_view_duration", parameters: [
                "time_seconds": Int(timeSpent),
                "positions_explored": selectedPositionCount.count,
                "total_positions": positionRanges.count
            ])
        }
    }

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
                Text(L10n.rangesTitle)
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(.white)

                Text(L10n.rangesSubtitle)
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(1.5)
                    .foregroundColor(.white.opacity(0.4))
            }

            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
    }

    private func legendItem(color: Color, label: String) -> some View {
        HStack(spacing: 5) {
            RoundedRectangle(cornerRadius: 3)
                .fill(color)
                .frame(width: 14, height: 14)
            Text(label)
                .font(.system(size: 11))
                .foregroundColor(.white.opacity(0.6))
        }
    }
}

// MARK: - 13x13 Range Grid

struct RangeGridView: View {
    let range: PositionRange

    var body: some View {
        GeometryReader { geo in
            let spacing: CGFloat = 2
            let cellSize = (geo.size.width - spacing * 12) / 13

            VStack(spacing: spacing) {
                ForEach(0..<13, id: \.self) { row in
                    HStack(spacing: spacing) {
                        ForEach(0..<13, id: \.self) { col in
                            let hand = handLabel(row: row, col: col)
                            RangeCell(
                                hand: hand,
                                cellSize: cellSize,
                                cellColor: cellColor(for: hand)
                            )
                        }
                    }
                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }

    private func cellColor(for hand: String) -> Color {
        if range.threeBetHands.contains(hand) {
            return Color(hex: 0xF5A623)
        }
        if range.openHands.contains(hand) {
            return PokerColors.actionCallLight
        }
        return Color.white.opacity(0.06)
    }
}

// MARK: - Single Cell

struct RangeCell: View {
    let hand: String
    let cellSize: CGFloat
    let cellColor: Color

    var body: some View {
        Text(hand)
            .font(.system(size: cellSize * 0.32, weight: .semibold))
            .foregroundColor(.white)
            .frame(width: cellSize, height: cellSize)
            .background(
                RoundedRectangle(cornerRadius: 3)
                    .fill(cellColor)
            )
    }
}
