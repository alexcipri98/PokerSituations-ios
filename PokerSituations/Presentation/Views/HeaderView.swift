//
//  HeaderView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI

struct HeaderView: View {
    var onMenuTapped: (() -> Void)? = nil
    var onTitleTapped: (() -> Void)? = nil
    var trailingAction: (() -> Void)? = nil

    var body: some View {
        HStack(spacing: 10) {
            if let onMenuTapped {
                Button(action: onMenuTapped) {
                    Image(systemName: "line.3.horizontal")
                        .font(.system(size: 24, weight: .medium))
                        .foregroundColor(PokerColors.textPrimary)
                        .frame(width: 44, height: 44)
                }
            } else {
                Spacer().frame(width: 44)
            }

            if let onTitleTapped {
                Button(action: onTitleTapped) {
                    Text(L10n.appName)
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(PokerColors.textPrimary)
                }
                .buttonStyle(.plain)
            }

            Spacer()

            if let trailingAction {
                Button(action: trailingAction) {
                    Image(systemName: "pencil")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(PokerColors.textPrimary)
                        .frame(width: 44, height: 44)
                }
            }
        }
    }
}
