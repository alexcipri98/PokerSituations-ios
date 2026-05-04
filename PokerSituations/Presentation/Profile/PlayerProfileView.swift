//
//  PlayerProfileView.swift
//  PokerSituations
//

import SwiftUI

struct PlayerProfileView: View {
    @StateObject private var viewModel = PlayerProfileViewModel()
    var onEditProfile: (() -> Void)? = nil
    
    var body: some View {
        ZStack {
            PokerColors.screenBackground
                .ignoresSafeArea()
            
            switch viewModel.state {
            case .loading:
                loadingState
            case .empty:
                emptyState
            case .content(let profile):
                contentState(profile)
            case .error(let message):
                errorState(message)
            }
        }
        .onAppear {
            viewModel.refreshProfile()
        }
    }
    
    // MARK: - Loading State
    
    private var loadingState: some View {
        VStack(spacing: 12) {
            ProgressView()
                .tint(PokerColors.accent)
            Text(L10n.profileLoading)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(PokerColors.textSecondary)
        }
    }
    
    // MARK: - Empty State
    
    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "person.crop.circle.badge.questionmark")
                .font(.system(size: 56))
                .foregroundColor(PokerColors.accent.opacity(0.6))
            
            Text(L10n.profileEmptyTitle)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(PokerColors.textPrimary)
            
            Text(L10n.profileEmptySubtitle)
                .font(.system(size: 14, weight: .regular))
                .foregroundColor(PokerColors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Button(action: { onEditProfile?() }) {
                Text(L10n.profileEmptyButton)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(PokerColors.accent)
                    )
            }
            .padding(.top, 8)
        }
    }
    
    // MARK: - Error State
    
    private func errorState(_ message: String) -> some View {
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 44))
                .foregroundColor(PokerColors.incorrectRed)
            
            Text(message)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(PokerColors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Button(action: { viewModel.clearError() }) {
                Text(L10n.profileRetry)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(PokerColors.accent)
                    )
            }
        }
    }
    
    // MARK: - Content State
    
    private func contentState(_ profile: UserProfile) -> some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: 20) {
                // Goal Card
                GoalCard(ambition: profile.ambition)
                
                // Experience & Bankroll
                ProfileSection(
                    header: ProfileSectionHeader(
                        icon: "clock",
                        title: L10n.profileSectionExperience
                    ),
                    rows: [
                        ProfileRowData(
                            icon: "clock",
                            label: L10n.profileRowExperience,
                            value: profile.experience,
                            variant: .neutral
                        ),
                        ProfileRowData(
                            icon: "dollarsign.circle",
                            label: L10n.profileRowBankroll,
                            value: profile.weeklyBudget,
                            variant: .neutral
                        )
                    ]
                )
                
                // Format & Style
                ProfileSection(
                    header: ProfileSectionHeader(
                        icon: "suit.spade.fill",
                        title: L10n.profileSectionFormat
                    ),
                    rows: [
                        ProfileRowData(
                            icon: "suit.spade.fill",
                            label: L10n.profileRowFormat,
                            value: profile.gameFormat,
                            variant: .primary
                        ),
                        ProfileRowData(
                            icon: "flame.fill",
                            label: L10n.profileRowStyle,
                            value: profile.playingStyle,
                            variant: .neutral
                        )
                    ]
                )
                
                // Mental Game
                ProfileSection(
                    header: ProfileSectionHeader(
                        icon: "heart.fill",
                        title: L10n.profileSectionMental
                    ),
                    rows: [
                        ProfileRowData(
                            icon: "heart.fill",
                            label: L10n.profileRowFrustration,
                            value: profile.frustration,
                            variant: .warning
                        ),
                        ProfileRowData(
                            icon: "book.fill",
                            label: L10n.profileRowHandReview,
                            value: profile.handReview,
                            variant: .neutral
                        )
                    ]
                )
                
                // Training
                ProfileSection(
                    header: ProfileSectionHeader(
                        icon: "target",
                        title: L10n.profileSectionTraining
                    ),
                    rows: [
                        ProfileRowData(
                            icon: "target",
                            label: L10n.profileRowPlan,
                            value: profile.trainingPreference,
                            variant: .primary
                        ),
                        ProfileRowData(
                            icon: "trophy.fill",
                            label: L10n.profileRowAmbition,
                            value: profile.ambition,
                            variant: .neutral
                        )
                    ]
                )
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 32)
        }
    }
}

// MARK: - Data Models

struct ProfileSectionHeader {
    let icon: String
    let title: String
}

struct ProfileRowData: Identifiable {
    let id = UUID()
    let icon: String
    let label: String
    let value: String?
    let variant: ValueChipVariant
}

enum ValueChipVariant {
    case neutral
    case primary
    case warning
}

// MARK: - GoalCard

struct GoalCard: View {
    let ambition: String?
    
    var body: some View {
        HStack(spacing: 14) {
            // Trophy icon container
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(PokerColors.accent.opacity(0.15))
                    .frame(width: 52, height: 52)
                
                Image(systemName: "trophy.fill")
                    .font(.system(size: 22))
                    .foregroundColor(PokerColors.accent)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(L10n.profileGoalTitle)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(PokerColors.textPrimary)
                
                Text(ambition ?? L10n.profileValueUnknown)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(PokerColors.textSecondary)
                    .lineLimit(2)
            }
            
            Spacer()
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: [
                            PokerColors.accent.opacity(0.08),
                            PokerColors.glassBackground
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(PokerColors.accent.opacity(0.2), lineWidth: 1)
                )
        )
    }
}

// MARK: - SectionHeader

struct ProfileSectionHeaderView: View {
    let header: ProfileSectionHeader
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: header.icon)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(PokerColors.accent)
            
            Text(header.title)
                .font(.system(size: 11, weight: .bold))
                .tracking(1.5)
                .foregroundColor(PokerColors.accent)
            
            Spacer()
        }
    }
}

// MARK: - ProfileSection

struct ProfileSection: View {
    let header: ProfileSectionHeader
    let rows: [ProfileRowData]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ProfileSectionHeaderView(header: header)
            
            VStack(spacing: 0) {
                ForEach(Array(rows.enumerated()), id: \.element.id) { index, row in
                    ProfileRow(data: row)
                    
                    if index < rows.count - 1 {
                        Divider()
                            .background(PokerColors.glassBorder)
                            .padding(.horizontal, 16)
                    }
                }
            }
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

// MARK: - ProfileRow

struct ProfileRow: View {
    let data: ProfileRowData
    
    var body: some View {
        HStack(spacing: 12) {
            // Icon in circle
            ZStack {
                Circle()
                    .fill(PokerColors.accent.opacity(0.1))
                    .frame(width: 36, height: 36)
                
                Image(systemName: data.icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(PokerColors.accent)
            }
            
            // Label
            Text(data.label)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(PokerColors.textPrimary)
            
            Spacer()
            
            // Value chip
            ValueChip(
                text: data.value ?? L10n.profileValueUnknown,
                variant: data.variant
            )
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

// MARK: - ValueChip

struct ValueChip: View {
    let text: String
    let variant: ValueChipVariant
    
    private var chipBackground: Color {
        switch variant {
        case .neutral:
            return Color.white.opacity(0.08)
        case .primary:
            return PokerColors.accent.opacity(0.12)
        case .warning:
            return PokerColors.incorrectRed.opacity(0.12)
        }
    }
    
    private var chipBorder: Color {
        switch variant {
        case .neutral:
            return Color.white.opacity(0.15)
        case .primary:
            return PokerColors.accent.opacity(0.25)
        case .warning:
            return PokerColors.incorrectRed.opacity(0.25)
        }
    }
    
    private var chipText: Color {
        switch variant {
        case .neutral:
            return PokerColors.textSecondary
        case .primary:
            return PokerColors.accent
        case .warning:
            return PokerColors.incorrectRed
        }
    }
    
    var body: some View {
        Text(text)
            .font(.system(size: 12, weight: .medium))
            .foregroundColor(chipText)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(chipBackground)
                    .overlay(
                        Capsule()
                            .stroke(chipBorder, lineWidth: 0.5)
                    )
            )
    }
}

// MARK: - Preview

#Preview {
    PlayerProfileView()
}
