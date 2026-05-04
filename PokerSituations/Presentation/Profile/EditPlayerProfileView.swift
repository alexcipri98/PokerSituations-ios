//
//  EditPlayerProfileView.swift
//  PokerSituations
//

import SwiftUI

struct EditPlayerProfileView: View {
    @StateObject private var viewModel = EditPlayerProfileViewModel()
    @Environment(\.dismiss) private var dismiss
    var onSave: ((SaveResult) -> Void)? = nil
    
    var body: some View {
        ZStack {
            PokerColors.screenBackground
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                editHeader
                
                // Scrollable form
                ScrollView(.vertical, showsIndicators: false) {
                    LazyVStack(spacing: 24) {
                        // Subtitle
                        HStack {
                            Text(L10n.profileEditSubtitle)
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(PokerColors.textPrimary)
                            Spacer()
                        }
                        
                        // Dynamic sections for each field
                        ForEach(ProfileField.allCases, id: \.rawValue) { field in
                            let question = viewModel.question(for: field)
                            DynamicSectionField(
                                icon: question.icon,
                                category: question.category,
                                question: question.question,
                                options: question.options,
                                selectedValue: viewModel.selectedValue(for: field),
                                onValueSelected: { value in
                                    withAnimation(.easeInOut(duration: 0.2)) {
                                        viewModel.updateField(field, value: value)
                                    }
                                }
                            )
                        }
                        
                        // Spacer for save button
                        Spacer().frame(height: 80)
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                }
                
                // Save button pinned to bottom
                saveButton
            }
        }
        .onChange(of: viewModel.saveResult) { _, result in
            guard let result else { return }
            onSave?(result)
            dismiss()
        }
    }
    
    // MARK: - Header
    
    private var editHeader: some View {
        HStack(spacing: 12) {
            Button(action: { dismiss() }) {
                Image(systemName: "arrow.left")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(PokerColors.textPrimary)
                    .frame(width: 40, height: 40)
            }
            
            Text(L10n.profileEditTitle)
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(PokerColors.textPrimary)
            
            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
    }
    
    // MARK: - Save Button
    
    private var saveButton: some View {
        Button(action: { viewModel.saveProfile() }) {
            Text(L10n.profileEditSave)
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(PokerColors.screenBackground)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(PokerColors.accent)
                )
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 16)
        .padding(.top, 8)
        .background(
            LinearGradient(
                colors: [
                    PokerColors.screenBackground.opacity(0),
                    PokerColors.screenBackground
                ],
                startPoint: .top,
                endPoint: .center
            )
        )
    }
}

// MARK: - DynamicSectionField

struct DynamicSectionField: View {
    let icon: String
    let category: String
    let question: String
    let options: [String]
    let selectedValue: String?
    let onValueSelected: (String) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Section header
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(PokerColors.accent)
                
                Text(category)
                    .font(.system(size: 11, weight: .bold))
                    .tracking(1.5)
                    .foregroundColor(PokerColors.accent)
                
                Spacer()
            }
            
            // Card with question + chips
            VStack(alignment: .leading, spacing: 16) {
                Text(question)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(PokerColors.textPrimary)
                
                // FlowLayout chips
                FlowLayout(spacing: 8) {
                    ForEach(options, id: \.self) { option in
                        SelectableChip(
                            text: option,
                            isSelected: selectedValue == option,
                            onTap: { onValueSelected(option) }
                        )
                    }
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(PokerColors.glassBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(PokerColors.glassBorder, lineWidth: 0.5)
                    )
            )
        }
    }
}

// MARK: - SelectableChip

struct SelectableChip: View {
    let text: String
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            Text(text)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(isSelected ? PokerColors.accent : PokerColors.textSecondary)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(
                    Capsule()
                        .fill(isSelected ? PokerColors.accent.opacity(0.12) : Color.white.opacity(0.06))
                        .overlay(
                            Capsule()
                                .stroke(
                                    isSelected ? PokerColors.accent : Color.white.opacity(0.15),
                                    lineWidth: isSelected ? 1.5 : 0.5
                                )
                        )
                )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - FlowLayout

struct FlowLayout: Layout {
    var spacing: CGFloat = 8
    
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = computeLayout(proposal: proposal, subviews: subviews)
        return result.size
    }
    
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = computeLayout(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(
                at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y),
                proposal: ProposedViewSize(subviews[index].sizeThatFits(.unspecified))
            )
        }
    }
    
    private struct LayoutResult {
        var positions: [CGPoint]
        var size: CGSize
    }
    
    private func computeLayout(proposal: ProposedViewSize, subviews: Subviews) -> LayoutResult {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var currentX: CGFloat = 0
        var currentY: CGFloat = 0
        var lineHeight: CGFloat = 0
        var totalHeight: CGFloat = 0
        var totalWidth: CGFloat = 0
        
        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            
            if currentX + size.width > maxWidth && currentX > 0 {
                currentX = 0
                currentY += lineHeight + spacing
                lineHeight = 0
            }
            
            positions.append(CGPoint(x: currentX, y: currentY))
            lineHeight = max(lineHeight, size.height)
            currentX += size.width + spacing
            totalWidth = max(totalWidth, currentX - spacing)
            totalHeight = currentY + lineHeight
        }
        
        return LayoutResult(
            positions: positions,
            size: CGSize(width: totalWidth, height: totalHeight)
        )
    }
}

// MARK: - Preview

#Preview {
    EditPlayerProfileView()
}
