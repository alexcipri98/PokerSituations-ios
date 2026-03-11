//
//  OnboardingViewModel.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import Foundation
import SwiftUI
import Combine
import FirebaseAnalytics

enum PaywallPlan: String, CaseIterable {
    case weekly, monthly, annual
}

final class OnboardingViewModel: ObservableObject {
    
    @Published var currentStep: Int = 0
    @Published var selectedOptions: [Int: String] = [:]
    @Published var isCompleted: Bool = false
    @Published var showFinalScreen: Bool = false
    @Published var selectedPlan: PaywallPlan = .annual
    
    let questions: [OnboardingQuestion] = [
        OnboardingQuestion(
            id: 0,
            icon: "clock.fill",
            category: L10n.onboardingQ1Category,
            question: L10n.onboardingQ1Question,
            options: [
                L10n.onboardingQ1Opt1,
                L10n.onboardingQ1Opt2,
                L10n.onboardingQ1Opt3,
                L10n.onboardingQ1Opt4
            ]
        ),
        OnboardingQuestion(
            id: 1,
            icon: "suit.spade.fill",
            category: L10n.onboardingQ2Category,
            question: L10n.onboardingQ2Question,
            options: [
                L10n.onboardingQ2Opt1,
                L10n.onboardingQ2Opt2,
                L10n.onboardingQ2Opt3,
                L10n.onboardingQ2Opt4,
                L10n.onboardingQ2Opt5
            ]
        ),
        OnboardingQuestion(
            id: 2,
            icon: "dollarsign.circle.fill",
            category: L10n.onboardingQ3Category,
            question: L10n.onboardingQ3Question,
            options: [
                L10n.onboardingQ3Opt1,
                L10n.onboardingQ3Opt2,
                L10n.onboardingQ3Opt3,
                L10n.onboardingQ3Opt4,
                L10n.onboardingQ3Opt5
            ]
        ),
        OnboardingQuestion(
            id: 3,
            icon: "flame.fill",
            category: L10n.onboardingQ4Category,
            question: L10n.onboardingQ4Question,
            options: [
                L10n.onboardingQ4Opt1,
                L10n.onboardingQ4Opt2,
                L10n.onboardingQ4Opt3,
                L10n.onboardingQ4Opt4,
                L10n.onboardingQ4Opt5
            ]
        ),
        OnboardingQuestion(
            id: 4,
            icon: "bolt.heart.fill",
            category: L10n.onboardingQ5Category,
            question: L10n.onboardingQ5Question,
            options: [
                L10n.onboardingQ5Opt1,
                L10n.onboardingQ5Opt2,
                L10n.onboardingQ5Opt3,
                L10n.onboardingQ5Opt4,
                L10n.onboardingQ5Opt5
            ]
        ),
        OnboardingQuestion(
            id: 5,
            icon: "book.fill",
            category: L10n.onboardingQ6Category,
            question: L10n.onboardingQ6Question,
            options: [
                L10n.onboardingQ6Opt1,
                L10n.onboardingQ6Opt2,
                L10n.onboardingQ6Opt3,
                L10n.onboardingQ6Opt4
            ]
        ),
        OnboardingQuestion(
            id: 6,
            icon: "trophy.fill",
            category: L10n.onboardingQ7Category,
            question: L10n.onboardingQ7Question,
            options: [
                L10n.onboardingQ7Opt1,
                L10n.onboardingQ7Opt2,
                L10n.onboardingQ7Opt3,
                L10n.onboardingQ7Opt4,
                L10n.onboardingQ7Opt5
            ]
        ),
        OnboardingQuestion(
            id: 7,
            icon: "target",
            category: L10n.onboardingQ8Category,
            question: L10n.onboardingQ8Question,
            options: [
                L10n.onboardingQ8Opt1,
                L10n.onboardingQ8Opt2,
                L10n.onboardingQ8Opt3,
                L10n.onboardingQ8Opt4
            ]
        )
    ]
    
    var totalSteps: Int { questions.count }
    
    var progress: CGFloat {
        CGFloat(currentStep + 1) / CGFloat(totalSteps)
    }
    
    var currentQuestion: OnboardingQuestion {
        questions[currentStep]
    }
    
    var canAdvance: Bool {
        selectedOptions[currentStep] != nil
    }
    
    var isLastStep: Bool {
        currentStep == totalSteps - 1
    }
    
    func selectOption(_ option: String) {
        withAnimation(.easeInOut(duration: 0.2)) {
            selectedOptions[currentStep] = option
        }
    }
    
    var selectedGameFormat: String {
        selectedOptions[1] ?? "poker"
    }
    
    func advance() {
        if currentStep == 0 {
            Analytics.logEvent("onBoardingStarted", parameters: [:])
        }
        if isLastStep {
            withAnimation(.easeInOut(duration: 0.35)) {
                showFinalScreen = true
            }
        } else {
            withAnimation(.easeInOut(duration: 0.35)) {
                currentStep += 1
            }
        }
    }
    
    func goBack() {
        if showFinalScreen {
            withAnimation(.easeInOut(duration: 0.35)) {
                showFinalScreen = false
            }
            return
        }
        guard currentStep > 0 else { return }
        withAnimation(.easeInOut(duration: 0.35)) {
            currentStep -= 1
        }
    }
    
    func completeOnboarding() {
        UserProfileManager.shared.completeOnboarding(answers: selectedOptions)
        Analytics.logEvent("onBoardingCompleted", parameters: ["experiencie": selectedOptions[0] ?? "-"])
        withAnimation(.easeInOut(duration: 0.4)) {
            isCompleted = true
        }
    }
}
