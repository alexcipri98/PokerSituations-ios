//
//  OnboardingStepView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI

struct OnboardingStepView: View {
    let question: OnboardingQuestion
    let selectedOption: String?
    let onSelect: (String) -> Void
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 24) {
                // Icon
                Image(systemName: question.icon)
                    .font(.system(size: 28))
                    .foregroundColor(.white)
                    .frame(width: 56, height: 56)
                    .background(Color(hex: "#00C896").opacity(0.15))
                    .cornerRadius(14)
                
                // Category label
                Text(question.category)
                    .font(.system(size: 12, weight: .bold))
                    .tracking(2)
                    .foregroundColor(Color(hex: "#00C896"))
                
                // Question
                Text(question.question)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)
                    .fixedSize(horizontal: false, vertical: true)
                
                Spacer().frame(height: 4)
                
                // Options
                VStack(spacing: 12) {
                    ForEach(question.options, id: \.self) { option in
                        OptionRow(
                            text: option,
                            isSelected: selectedOption == option,
                            onTap: { onSelect(option) }
                        )
                    }
                }
            }
            .padding(.bottom, 20)
        }
    }
}

struct OptionRow: View {
    let text: String
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                Text(text)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                
                Spacer()
                
                Circle()
                    .strokeBorder(
                        isSelected ? Color(hex: "#00C896") : Color.white.opacity(0.3),
                        lineWidth: isSelected ? 0 : 1.5
                    )
                    .background(
                        Circle()
                            .fill(isSelected ? Color(hex: "#00C896") : Color.clear)
                    )
                    .overlay(
                        isSelected ?
                        Image(systemName: "checkmark")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(.white)
                        : nil
                    )
                    .frame(width: 24, height: 24)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 18)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.white.opacity(isSelected ? 0.1 : 0.05))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .strokeBorder(
                        isSelected ? Color(hex: "#00C896").opacity(0.5) : Color.white.opacity(0.1),
                        lineWidth: 1
                    )
            )
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}
