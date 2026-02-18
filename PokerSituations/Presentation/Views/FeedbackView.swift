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
    
    @State private var showWhyNotOthers = false

    var body: some View {
        ZStack {
            VStack(spacing: 24) {

            // Icon
            Image(systemName: wasCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 72))
                .foregroundColor(wasCorrect ? .green : .red)

            // Title
            Text(wasCorrect ? L10n.feedbackCorrect : L10n.feedbackIncorrect)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)

            // Correct action (only when wrong)
            if !wasCorrect {
                Text("\(L10n.feedbackCorrectOption): \(correctAction.rawValue.uppercased())")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(Color(hex: "#F5A623"))
            }

            // Explanation box
            VStack(alignment: .leading, spacing: 12) {
                Text(explanation.localizedSummary)
                    .font(.headline)
                    .foregroundColor(.white)

                ForEach(explanation.localizedDetails, id: \.self) { line in
                    Text("• \(line)")
                        .foregroundColor(.gray)
                }
                
                // Why not others?
                if !explanation.localizedWhyNotOthers.isEmpty {
                    Divider()
                        .background(Color.gray.opacity(0.3))
                    
                    Button {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            showWhyNotOthers.toggle()
                        }
                    } label: {
                        HStack {
                            Text(L10n.feedbackWhyNotOthers)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(Color(hex: "#5B7FFF"))
                            
                            Spacer()
                            
                            Image(systemName: "chevron.down")
                                .font(.caption)
                                .foregroundColor(Color(hex: "#5B7FFF"))
                                .rotationEffect(.degrees(showWhyNotOthers ? 180 : 0))
                        }
                    }
                    
                    if showWhyNotOthers {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(explanation.localizedWhyNotOthers.sorted(by: { $0.key < $1.key }), id: \.key) { action, reason in
                                HStack(alignment: .top, spacing: 8) {
                                    Text(action.uppercased())
                                        .font(.caption)
                                        .fontWeight(.bold)
                                        .foregroundColor(.orange)
                                        .frame(width: 50, alignment: .leading)
                                    
                                    Text(reason)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                            }
                        }
                        .transition(.opacity.combined(with: .move(edge: .top)))
                    }
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.black.opacity(0.35))
            .cornerRadius(16)

            // Next button
            Button(action: onNext) {
                Text(L10n.feedbackNext)
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(Color(hex: "#00C27A"))
                    .foregroundColor(.black)
                    .cornerRadius(14)
            }
        }
        }
        .padding()
        .background(
            Color.black.opacity(0.8)
                .ignoresSafeArea()
        )
    }
}
