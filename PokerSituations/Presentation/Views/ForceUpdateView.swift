//
//  ForceUpdateView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 19/2/26.
//

import SwiftUI

struct ForceUpdateView: View {
    
    private let appStoreURL = URL(string: "https://apps.apple.com/app/idYOUR_APP_ID")!
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, Color(hex: "#0B1220")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                Spacer()
                
                // Icon
                Image("PokerSituationsLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 160, height: 160)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(.bottom, 40)
                
                // Title
                Text(L10n.forceUpdateTitle)
                    .font(.system(size: 26, weight: .black))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 16)
                
                // Subtitle
                Text(L10n.forceUpdateSubtitle)
                    .font(.system(size: 15, weight: .regular))
                    .foregroundColor(.white.opacity(0.5))
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, 40)
                
                Spacer()
                
                // Update button
                Button {
                    UIApplication.shared.open(appStoreURL)
                } label: {
                    Text(L10n.forceUpdateButton)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(
                                    LinearGradient(
                                        colors: [Color(hex: "#5B7FFF"), Color(hex: "#4A6AE5")],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                        )
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 48)
            }
        }
        .interactiveDismissDisabled()
    }
}
