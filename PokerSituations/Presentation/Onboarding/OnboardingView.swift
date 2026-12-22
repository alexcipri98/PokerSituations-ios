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
    
}
