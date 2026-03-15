//
//  SideMenuView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 14/3/26.
//

import SwiftUI

struct SideMenuView: View {
    @Binding var isShowing: Bool
    @StateObject private var router = NavigationRouter.shared
    var onItemSelected: ((MenuItem) -> Void)? = nil
    private let closeAnimationDuration: Double = 0.28
    
    enum MenuItem: String, CaseIterable {
        case practice = "menu.practice"
        case statistics = "menu.statistics"
        case learning = "menu.learning"
        case profile = "menu.profile"
        case settings = "menu.settings"
        
        var localizedTitle: String {
            switch self {
            case .practice: return L10n.menuPractice
            case .statistics: return L10n.menuStatistics
            case .learning: return L10n.menuLearning
            case .profile: return L10n.menuProfile
            case .settings: return L10n.menuSettings
            }
        }
        
        var icon: String {
            switch self {
            case .practice: return "book.fill"
            case .statistics: return "chart.bar.fill"
            case .learning: return "graduationcap.fill"
            case .profile: return "person.fill"
            case .settings: return "gearshape.fill"
            }
        }
        
        var isBottomSection: Bool {
            return self == .settings
        }
    }
    
    var body: some View {
        GeometryReader { geometry in
            HStack(spacing: 0) {
                // Side menu content
                VStack(spacing: 0) {
                    // Header section
                    headerSection
                    
                    // Main menu items
                    ScrollView {
                        LazyVStack(spacing: 0) {
                            ForEach(MenuItem.allCases.filter { !$0.isBottomSection }, id: \.self) { item in
                                SideMenuItem(
                                    item: item,
                                    isSelected: currentSelectedItem == item
                                ) {
                                    handleMenuTap(item)
                                }
                            }
                        }
                    }
                    
                    Spacer()
                    
                    // Bottom section divider
                    Divider()
                        .background(PokerColors.blindChipLight)
                    
                    // Bottom menu items
                    VStack(spacing: 0) {
                        ForEach(MenuItem.allCases.filter { $0.isBottomSection }, id: \.self) { item in
                            SideMenuItem(
                                item: item,
                                isSelected: currentSelectedItem == item
                            ) {
                                handleMenuTap(item)
                            }
                        }
                    }
                    .padding(.bottom, 20)
                }
                .frame(width: geometry.size.width * 0.75)
                .background(PokerColors.screenBackground)
                .offset(x: isShowing ? 0 : -geometry.size.width * 0.75)
                .animation(.easeInOut(duration: 0.3), value: isShowing)
                
                // Overlay background
                if isShowing {
                    Color.black.opacity(0.3)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                isShowing = false
                            }
                        }
                        .transition(.opacity)
                }
            }
        }
    }
    
    private var headerSection: some View {
        VStack {
            HStack {
                // App icon placeholder
                Image("PokerSituationsLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 36, height: 36)
                
                // App name
                Text("Poker Situations")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(PokerColors.textPrimary)
                Spacer()
            }
            .padding(.top, 80)
            .padding(.leading, 30)
            .onTapGesture {
                handleMenuTap(.practice)
            }
            Divider()
                .background(PokerColors.blindChipLight.opacity(0.3))
                .padding(.top, 10)
        }.padding(.bottom, 8)
    }
    
    private func handleMenuTap(_ item: MenuItem) {
        withAnimation(.easeOut(duration: closeAnimationDuration)) {
            isShowing = false
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + closeAnimationDuration) {
            if let onItemSelected {
                onItemSelected(item)
                return
            }

            // Handle navigation based on selected item
            switch item {
            case .practice:
                NavigationRouter.shared.currentSection = .practice
            case .statistics:
                NavigationRouter.shared.currentSection = .stats
            case .learning:
                NavigationRouter.shared.currentSection = .learning
            case .profile:
                NavigationRouter.shared.currentSection = .profile
            case .settings:
                NavigationRouter.shared.currentSection = .settings
            }
        }
    }

    private var currentSelectedItem: MenuItem {
        switch router.currentSection {
        case .practice:
            return .practice
        case .stats:
            return .statistics
        case .learning:
            return .learning
        case .profile:
            return .profile
        case .settings:
            return .settings
        }
    }
}

// MARK: - Side Menu Item Component

struct SideMenuItem: View {
    let item: SideMenuView.MenuItem
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                // Icon
                Image(systemName: item.icon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(isSelected ? PokerColors.accent : PokerColors.textSecondary)
                    .frame(width: 24)
                
                // Text
                Text(item.localizedTitle)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(isSelected ? PokerColors.accent : PokerColors.textPrimary)
                
                Spacer()
            }
            .padding(.horizontal, 30)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? PokerColors.accent.opacity(0.1) : Color.clear)
                    .padding(.horizontal, 12)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Preview

#Preview {
    SideMenuView(isShowing: .constant(true))
}
