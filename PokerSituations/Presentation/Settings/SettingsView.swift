//
//  SettingsView.swift
//  PokerSituations
//

import SwiftUI
import StoreKit

struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    
    var body: some View {
        ZStack {
            PokerColors.screenBackground
                .ignoresSafeArea()
            
            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(alignment: .leading, spacing: 24) {
                    
                    // Title
                    Text(L10n.settingsTitle)
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(PokerColors.textPrimary)
                    
                    // MARK: Notifications
                    settingsSection(title: L10n.settingsSectionNotifications) {
                        SettingsSwitchRow(
                            icon: "bell.badge.fill",
                            title: L10n.settingsNotificationsDailyTitle,
                            subtitle: L10n.settingsNotificationsDailySubtitle,
                            isOn: $viewModel.isDailyReminderEnabled,
                            onChange: { viewModel.toggleDailyReminder($0) }
                        )
                        
                        settingsDivider
                        
                        SettingsSwitchRow(
                            icon: "bell.fill",
                            title: L10n.settingsNotificationsInactivityTitle,
                            subtitle: L10n.settingsNotificationsInactivitySubtitle,
                            isOn: $viewModel.isInactivityReminderEnabled,
                            onChange: { viewModel.toggleInactivityReminder($0) }
                        )
                        
                        settingsDivider
                        
                        SettingsNavigationRow(
                            icon: "bell.slash.fill",
                            title: L10n.settingsNotificationsSystemTitle,
                            subtitle: L10n.settingsNotificationsSystemSubtitle,
                            action: { openSystemNotificationSettings() }
                        )
                    }
                    
                    // MARK: Support
                    settingsSection(title: L10n.settingsSectionSupport) {
                        SettingsNavigationRow(
                            icon: "star.fill",
                            title: L10n.settingsSupportRateTitle,
                            subtitle: L10n.settingsSupportRateSubtitle,
                            action: { openAppStoreForRating() }
                        )
                    }
                    
                    // MARK: Legal
                    settingsSection(title: L10n.settingsSectionLegal) {
                        SettingsNavigationRow(
                            icon: "doc.text.fill",
                            title: L10n.settingsLegalTermsTitle,
                            subtitle: nil,
                            action: { openURL("https://yugocoapps.com/pokersituations/terms") }
                        )
                        
                        settingsDivider
                        
                        SettingsNavigationRow(
                            icon: "lock.shield.fill",
                            title: L10n.settingsLegalPrivacyTitle,
                            subtitle: nil,
                            action: { openURL("https://yugocoapps.com/pokersituations/privacy") }
                        )
                    }
                    
                    // MARK: About
                    settingsSection(title: L10n.settingsSectionAbout) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(L10n.appName)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(PokerColors.textPrimary)
                            
                            Text(L10n.settingsAboutVersion(viewModel.appVersion, viewModel.buildNumber))
                                .font(.system(size: 13, weight: .regular))
                                .foregroundColor(PokerColors.textSecondary)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 16)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
        }
    }
    
    // MARK: - Helpers
    
    @ViewBuilder
    private func settingsSection(title: String, @ViewBuilder content: () -> some View) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            SettingsSectionHeader(title: title)
            
            VStack(spacing: 0) {
                content()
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
    
    private var settingsDivider: some View {
        Divider()
            .background(PokerColors.glassBorder)
            .padding(.horizontal, 16)
    }
    
    private func openSystemNotificationSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(url)
        }
    }
    
    private func openURL(_ urlString: String) {
        if let url = URL(string: urlString) {
            UIApplication.shared.open(url)
        }
    }
    
    private func openAppStoreForRating() {
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: scene)
        }
    }
}

// MARK: - SettingsSectionHeader

struct SettingsSectionHeader: View {
    let title: String
    
    var body: some View {
        Text(title)
            .font(.system(size: 11, weight: .bold))
            .tracking(1.5)
            .foregroundColor(PokerColors.accent)
    }
}

// MARK: - SettingsSwitchRow

struct SettingsSwitchRow: View {
    let icon: String
    let title: String
    let subtitle: String
    @Binding var isOn: Bool
    let onChange: (Bool) -> Void
    
    var body: some View {
        HStack(spacing: 14) {
            // Icon
            ZStack {
                Circle()
                    .fill(PokerColors.accent.opacity(0.1))
                    .frame(width: 36, height: 36)
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(PokerColors.accent)
            }
            .accessibilityHidden(true)
            
            // Text
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(PokerColors.textPrimary)
                Text(subtitle)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(PokerColors.textSecondary)
            }
            
            Spacer()
            
            // Toggle
            Toggle("", isOn: Binding(
                get: { isOn },
                set: { newVal in
                    isOn = newVal
                    onChange(newVal)
                }
            ))
            .labelsHidden()
            .tint(PokerColors.accent)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .contentShape(Rectangle())
        .onTapGesture {
            let newVal = !isOn
            isOn = newVal
            onChange(newVal)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(title). \(subtitle)")
        .accessibilityValue(isOn ? "activado" : "desactivado")
        .accessibilityAddTraits(.isButton)
    }
}

// MARK: - SettingsNavigationRow

struct SettingsNavigationRow: View {
    let icon: String
    let title: String
    let subtitle: String?
    let action: () -> Void
    
    @State private var isPressed = false
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                // Icon
                ZStack {
                    Circle()
                        .fill(PokerColors.accent.opacity(0.1))
                        .frame(width: 36, height: 36)
                    Image(systemName: icon)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(PokerColors.accent)
                }
                .accessibilityHidden(true)
                
                // Text
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(PokerColors.textPrimary)
                    
                    if let subtitle {
                        Text(subtitle)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(PokerColors.textSecondary)
                    }
                }
                
                Spacer()
                
                // Chevron
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(PokerColors.textSecondary)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(isPressed ? PokerColors.glassBackgroundLight : Color.clear)
        }
        .buttonStyle(PressableButtonStyle())
        .accessibilityLabel(subtitle != nil ? "\(title). \(subtitle!)" : title)
        .accessibilityAddTraits(.isButton)
    }
}

// MARK: - PressableButtonStyle

struct PressableButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(configuration.isPressed ? PokerColors.glassBackgroundLight : Color.clear)
            .animation(.easeInOut(duration: 0.12), value: configuration.isPressed)
    }
}

// MARK: - Preview

#Preview {
    SettingsView()
}
