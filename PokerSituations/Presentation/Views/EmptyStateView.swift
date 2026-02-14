//
//  EmptyStateView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 7/2/26.
//

import SwiftUI

struct EmptyStateView: View {

    let onRetry: () -> Void

    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: "tray")
                .font(.system(size: 48))
                .foregroundColor(.white.opacity(0.6))

            Text(L10n.emptyTitle)
                .font(.headline)
                .foregroundColor(.white)

            Text(L10n.emptySubtitle)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.7))
                .multilineTextAlignment(.center)

            Button(action: onRetry) {
                Text(L10n.emptyRetry)
                    .font(.headline)
                    .padding(.horizontal, 36)
                    .padding(.vertical, 12)
                    .background(Color.green)
                    .foregroundColor(.black)
                    .cornerRadius(14)
            }
        }
        .padding()
    }
}
