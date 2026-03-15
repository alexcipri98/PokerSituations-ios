//
//  NavigationRouter.swift
//  PokerSituations
//

import Foundation
import Combine

enum AppSection {
    case practice
    case stats
    case learning
    case profile
    case settings
}

final class NavigationRouter: ObservableObject {
    static let shared = NavigationRouter()

    @Published var currentSection: AppSection = .practice
    @Published var shouldOpenPractice = false
    @Published var shouldOpenLearn = false
    @Published var shouldOpenStats = false
    @Published var shouldOpenProfile = false
    @Published var shouldOpenSettings = false

    private init() {}
}
