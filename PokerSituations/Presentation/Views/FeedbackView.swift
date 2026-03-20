//
//  FeedbackView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 7/2/26.
//

import SwiftUI

struct FeedbackView: View {
    let wasCorrect: Bool
    let correctAction: ActionType
    let explanation: Explanation
    let onNext: () -> Void

    @State private var sheetHeight: CGFloat = 500

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 16) {
                feedbackIcon
                    .padding(.top, 24)

                Text(wasCorrect ? L10n.feedbackCorrect : L10n.feedbackIncorrect)
                    .font(.system(size: 28, weight: .heavy))
                    .foregroundColor(wasCorrect ? Color(hex: "#00C86B") : Color(hex: "#FF5252"))

                if !wasCorrect {
                    VStack(spacing: 6) {
                        Text(L10n.feedbackCorrectOption.uppercased())
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.white.opacity(0.5))
                            .tracking(1)
                        actionChip(correctAction.rawValue.uppercased(), tint: Color(hex: "#00C86B"))
                    }
                }

                Text(explanation.localizedSummary)
                    .font(.system(size: 16, weight: .medium))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white.opacity(0.9))
                    .padding(.horizontal, 4)

                if !explanation.localizedDetails.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(explanation.localizedDetails, id: \.self) { line in
                            HStack(alignment: .top, spacing: 8) {
                                Text("•")
                                    .font(.system(size: 14))
                                    .foregroundColor(PokerColors.accent)
                                Text(line)
                                    .font(.system(size: 14))
                                    .foregroundColor(.white.opacity(0.75))
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                if !explanation.localizedWhyNotOthers.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Divider()
                            .background(Color.white.opacity(0.12))

                        Text(L10n.feedbackWhyNotOthers.uppercased())
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.white)
                            .tracking(1)

                        ForEach(explanation.localizedWhyNotOthers.sorted(by: { $0.key < $1.key }), id: \.key) { action, reason in
                            HStack(alignment: .top, spacing: 10) {
                                actionChip(action.uppercased(), tint: chipTint(for: action))
                                Text(reason)
                                    .font(.system(size: 14))
                                    .foregroundColor(.white.opacity(0.75))
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 20)

            Divider()
                .background(Color.white.opacity(0.08))

            Button(action: onNext) {
                Text(L10n.feedbackNext)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Color(hex: "#05262F"))
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(Color(hex: "#1DD7F2"))
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 24)
            .padding(.top, 16)
            .padding(.bottom, 24)
            .ignoresSafeArea(.container, edges: .bottom)
        }
        .fixedSize(horizontal: false, vertical: true)
        .background(
            GeometryReader { geo in
                Color.clear
                    .onAppear { sheetHeight = geo.size.height }
            }
        )
        .frame(maxWidth: .infinity)
        .presentationDetents([.height(sheetHeight)])
        .presentationDragIndicator(.hidden)
        .presentationBackground(Color(hex: "#121826"))
    }

    private var feedbackIcon: some View {
        Group {
            if wasCorrect {
                ZStack {
                    Circle()
                        .fill(Color(hex: "#00C86B"))
                    Image(systemName: "checkmark")
                        .font(.system(size: 28, weight: .black))
                        .foregroundColor(.white)
                }
            } else {
                ZStack {
                    Triangle()
                        .fill(Color(hex: "#FF5252"))
                    Image(systemName: "exclamationmark")
                        .font(.system(size: 28, weight: .black))
                        .foregroundColor(.white)
                        .offset(y: 5)
                }
            }
        }
        .frame(width: 76, height: 76)
    }

    private func actionChip(_ title: String, tint: Color) -> some View {
        Text(title)
            .font(.system(size: 12, weight: .bold))
            .foregroundColor(tint)
            .padding(.horizontal, 12)
            .padding(.vertical, 5)
            .background(
                Capsule()
                    .fill(tint.opacity(0.12))
            )
            .overlay(
                Capsule()
                    .stroke(tint, lineWidth: 1)
            )
    }

    private func chipTint(for action: String) -> Color {
        switch action.uppercased() {
        case "CALL":
            return Color(hex: "#00C86B")
        case "RAISE", "BET", "OPEN", "3BET", "4BET", "RERAISE":
            return Color(hex: "#F5A623")
        default:
            return Color.white.opacity(0.65)
        }
    }
}

private struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}
