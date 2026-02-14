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
            category: "EXPERIENCIA PROFESIONAL",
            question: "¿Cuánto tiempo llevas jugando a nivel profesional?",
            options: [
                "Menos de 1 año",
                "1 a 3 años",
                "3 a 5 años",
                "Más de 5 años"
            ]
        ),
        OnboardingQuestion(
            id: 1,
            icon: "dollarsign.circle.fill",
            category: "PRESUPUESTO SEMANAL",
            question: "¿Cuánto dinero sueles destinar a la semana a torneos o partidas?",
            options: [
                "Menos de 50€",
                "50€ – 200€",
                "200€ – 500€",
                "Más de 500€"
            ]
        ),
        OnboardingQuestion(
            id: 2,
            icon: "flame.fill",
            category: "ESTILO DE JUEGO",
            question: "¿Cómo definirías tu estilo de juego?",
            options: [
                "Conservador (tight-passive)",
                "Equilibrado (tight-aggressive)",
                "Agresivo (loose-aggressive)",
                "Superagresivo (maniac)"
            ]
        ),
        OnboardingQuestion(
            id: 3,
            icon: "suit.spade.fill",
            category: "MODALIDAD PREFERIDA",
            question: "¿Qué modalidad de poker juegas con más frecuencia?",
            options: [
                "Cash Game",
                "Torneos MTT",
                "Sit & Go",
                "Varias modalidades"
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
