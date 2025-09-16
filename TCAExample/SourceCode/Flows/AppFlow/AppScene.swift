//
//  AppScene.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import SwiftUI
import ComposableArchitecture

struct AppScene: View {
    var store: StoreOf<AppFeature>
    
    var body: some View {
        WithPerceptionTracking {
            switch store.appState {
            case .onboarding:
                if let store = store.scope(state: \.onboardingState, action: \.child.onboarding) {
                    NavigationStack {
                        OnboardingRootScene(store: store)
                    }
                }
            case .quiz:
                if let store = store.scope(state: \.quizState, action: \.child.quiz) {
                    NavigationStack {
                        QuizScene(store: store)
                    }
                }
            case .dashboard:
                if let store = store.scope(state: \.dashboardState, action: \.child.dashboard) {
                    DashboardScene(store: store)
                }
            }
        }
    }
}
