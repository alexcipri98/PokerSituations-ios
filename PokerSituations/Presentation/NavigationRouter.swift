//
//  NavigationRouter.swift
//  PokerSituations
//

import Foundation
import Combine

final class NavigationRouter: ObservableObject {
    static let shared = NavigationRouter()

    @Published var shouldOpenLearn = false

    private init() {}
}
