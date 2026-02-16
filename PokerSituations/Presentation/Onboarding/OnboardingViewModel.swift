//
//  OnboardingViewModel.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import Foundation
import SwiftUI
import Combine

final class OnboardingViewModel: ObservableObject {
    
    @Published var currentStep: Int = 0
    @Published var selectedOptions: [Int: String] = [:]
    @Published var isCompleted: Bool = false
    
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
            icon: "dollarsign.circle.fill",
            category: L10n.onboardingQ2Category,
            question: L10n.onboardingQ2Question,
            options: [
                L10n.onboardingQ2Opt1,
                L10n.onboardingQ2Opt2,
                L10n.onboardingQ2Opt3,
                L10n.onboardingQ2Opt4
            ]
        ),
        OnboardingQuestion(
            id: 2,
            icon: "flame.fill",
            category: L10n.onboardingQ3Category,
            question: L10n.onboardingQ3Question,
            options: [
                L10n.onboardingQ3Opt1,
                L10n.onboardingQ3Opt2,
                L10n.onboardingQ3Opt3,
                L10n.onboardingQ3Opt4
            ]
        ),
        OnboardingQuestion(
            id: 3,
            icon: "suit.spade.fill",
            category: L10n.onboardingQ4Category,
            question: L10n.onboardingQ4Question,
            options: [
                L10n.onboardingQ4Opt1,
                L10n.onboardingQ4Opt2,
                L10n.onboardingQ4Opt3,
                L10n.onboardingQ4Opt4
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
    
    func advance() {
        if isLastStep {
            completeOnboarding()
        } else {
            withAnimation(.easeInOut(duration: 0.35)) {
                currentStep += 1
            }
        }
    }
    
    func goBack() {
        guard currentStep > 0 else { return }
        withAnimation(.easeInOut(duration: 0.35)) {
            currentStep -= 1
        }
    }
    
    private func completeOnboarding() {
        UserProfileManager.shared.completeOnboarding(
            experienceYears: selectedOptions[0],
            weeklyBudget: selectedOptions[1],
            playingStyle: selectedOptions[2],
            preferredGameType: selectedOptions[3]
        )
        
        withAnimation(.easeInOut(duration: 0.4)) {
            isCompleted = true
        }
    }
}
