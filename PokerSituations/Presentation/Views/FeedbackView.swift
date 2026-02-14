//
//  FeedbackView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 7/2/26.
//

import SwiftUI

struct FeedbackView: View {
    let wasCorrect: Bool
    let explanation: Explanation
    let onNext: () -> Void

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

            // Explanation box
            VStack(alignment: .leading, spacing: 12) {
                Text(explanation.summary)
                    .font(.headline)
                    .foregroundColor(.white)

                ForEach(explanation.details, id: \.self) { line in
                    Text("• \(line)")
                        .foregroundColor(.gray)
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
