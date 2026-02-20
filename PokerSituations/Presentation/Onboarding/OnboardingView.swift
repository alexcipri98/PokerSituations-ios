//
//  OnboardingView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI

struct OnboardingView: View {
    @StateObject private var viewModel = OnboardingViewModel()
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [.black, Color(hex: "#0B1220")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                if viewModel.showFinalScreen {
                    finalScreen
                } else {
                    // Progress bar
                    progressBar
                        .padding(.top, 12)
                        .padding(.horizontal, 24)
                    
                    // Step content
                    TabView(selection: $viewModel.currentStep) {
                        ForEach(viewModel.questions) { question in
                            OnboardingStepView(
                                question: question,
                                selectedOption: viewModel.selectedOptions[question.id],
                                onSelect: { option in
                                    viewModel.selectOption(option)
                                }
                            )
                            .padding(.horizontal, 24)
                            .padding(.top, 32)
                            .tag(question.id)
                        }
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))
                    .animation(.easeInOut(duration: 0.35), value: viewModel.currentStep)
                    
                    // Bottom bar
                    bottomBar
                        .padding(.horizontal, 24)
                        .padding(.bottom, 16)
                }
            }
        }
    }
    
    // MARK: - Progress Bar
    
    private var progressBar: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 3)
                    .fill(Color.white.opacity(0.1))
                    .frame(height: 5)
                
                RoundedRectangle(cornerRadius: 3)
                    .fill(Color(hex: "#00C896"))
                    .frame(width: geo.size.width * viewModel.progress, height: 5)
                    .animation(.easeInOut(duration: 0.35), value: viewModel.progress)
            }
        }
        .frame(height: 5)
    }
    
    // MARK: - Bottom Bar
    
    private var bottomBar: some View {
        HStack {
            // Step indicator
            Text(L10n.onboardingStepOf(viewModel.currentStep + 1, viewModel.totalSteps))
                .font(.system(size: 12, weight: .bold))
                .tracking(1.5)
                .foregroundColor(.white.opacity(0.4))
            
            Spacer()
            
            // Back button
            if viewModel.currentStep > 0 {
                Button(action: { viewModel.goBack() }) {
                    Image(systemName: "arrow.left")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white.opacity(0.5))
                        .frame(width: 44, height: 44)
                        .background(Color.white.opacity(0.08))
                        .clipShape(Circle())
                }
                .transition(.opacity)
            }
            
            // Next / Finish button
            Button(action: { viewModel.advance() }) {
                HStack(spacing: 8) {
                    Text(viewModel.isLastStep ? L10n.onboardingFinish : L10n.onboardingNext)
                        .font(.system(size: 15, weight: .semibold))
                    
                    Image(systemName: viewModel.isLastStep ? "checkmark" : "arrow.right")
                        .font(.system(size: 13, weight: .bold))
                }
                .foregroundColor(.white)
                .padding(.horizontal, 24)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(
                            viewModel.canAdvance
                            ? Color(hex: "#00C896")
                            : Color.white.opacity(0.1)
                        )
                )
            }
            .disabled(!viewModel.canAdvance)
            .animation(.easeInOut(duration: 0.2), value: viewModel.canAdvance)
        }
    }
    
    // MARK: - Paywall Screen
    
    private var finalScreen: some View {
        VStack(spacing: 0) {
            // Close button (X) top-left
            HStack {
                Button(action: { viewModel.completeOnboarding() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white.opacity(0.4))
                        .frame(width: 36, height: 36)
                        .background(Color.white.opacity(0.08))
                        .clipShape(Circle())
                }
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 0) {
                    // Logo
                    Image("PokerSituationsLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                        .padding(.top, 8)
                        .padding(.bottom, 20)
                    
                    // Title
                    Text(L10n.paywallTitle)
                        .font(.system(size: 26, weight: .black))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 10)
                    
                    // Subtitle
                    Text(L10n.paywallSubtitle(viewModel.selectedGameFormat))
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(.white.opacity(0.5))
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                        .padding(.horizontal, 24)
                        .padding(.bottom, 24)
                    
                    // Features
                    VStack(spacing: 12) {
                        paywallFeatureRow(icon: "infinity", text: L10n.paywallFeature1)
                        paywallFeatureRow(icon: "eye.slash.fill", text: L10n.paywallFeature2)
                        paywallFeatureRow(icon: "chart.bar.fill", text: L10n.paywallFeature3)
                        paywallFeatureRow(icon: "arrow.counterclockwise", text: L10n.paywallFeature4)
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 28)
                    
                    // Plan cards
                    HStack(spacing: 10) {
                        planCard(
                            plan: .weekly,
                            label: L10n.paywallWeekly,
                            price: L10n.paywallWeeklyPrice,
                            badge: nil
                        )
                        planCard(
                            plan: .monthly,
                            label: L10n.paywallMonthly,
                            price: L10n.paywallMonthlyPrice,
                            badge: nil
                        )
                        planCard(
                            plan: .annual,
                            label: L10n.paywallAnnual,
                            price: L10n.paywallAnnualPrice,
                            badge: L10n.paywallAnnualSave
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 24)
                }
            }
            
            // CTA Button
            Button(action: {
                // TODO: Trigger StoreKit purchase for viewModel.selectedPlan
            }) {
                Text(L10n.paywallButton)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(
                                LinearGradient(
                                    colors: [Color(hex: "#00C896"), Color(hex: "#00A87A")],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                    )
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 8)
            
            // Restore purchases
            Button(action: {
                // TODO: Restore purchases
            }) {
                Text(L10n.paywallRestore)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white.opacity(0.3))
            }
            .padding(.bottom, 6)
            
            // Continue free
            Button(action: { viewModel.completeOnboarding() }) {
                Text(L10n.paywallFree)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.white.opacity(0.35))
            }
            .padding(.bottom, 24)
        }
    }
    
    // MARK: - Paywall Helpers
    
    private func paywallFeatureRow(icon: String, text: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(Color(hex: "#00C896"))
                .frame(width: 32, height: 32)
                .background(Color(hex: "#00C896").opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            Text(text)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(.white.opacity(0.85))
            
            Spacer()
            
            Image(systemName: "checkmark")
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(Color(hex: "#00C896"))
        }
    }
    
    private func planCard(plan: PaywallPlan, label: String, price: String, badge: String?) -> some View {
        let isSelected = viewModel.selectedPlan == plan
        
        return Button(action: {
            withAnimation(.easeInOut(duration: 0.2)) {
                viewModel.selectedPlan = plan
            }
        }) {
            VStack(spacing: 6) {
                if let badge {
                    Text(badge)
                        .font(.system(size: 9, weight: .black))
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Color(hex: "#00C896"))
                        .clipShape(Capsule())
                } else {
                    Spacer().frame(height: 18)
                }
                
                Text(label)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(isSelected ? .white : .white.opacity(0.5))
                
                Text(price)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(isSelected ? Color(hex: "#00C896") : .white.opacity(0.35))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(isSelected ? Color.white.opacity(0.1) : Color.white.opacity(0.04))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .strokeBorder(
                        isSelected ? Color(hex: "#00C896").opacity(0.6) : Color.white.opacity(0.08),
                        lineWidth: isSelected ? 1.5 : 1
                    )
            )
        }
        .buttonStyle(.plain)
    }
}
