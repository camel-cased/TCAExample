//
//  AppFeature.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import Foundation
import ComposableArchitecture

// MARK: - AppState
enum AppFlowState {
    case onboarding
    case quiz
    case dashboard
}

// MARK: - Feature
@Reducer
struct AppFeature {
    
    // MARK: - Dependencies
    @Dependency(\.services) var services
    
    // MARK: - State
    @ObservableState
    struct State: Equatable {
        var appState: AppFlowState
        
        // MARK: - ChildStates
        var onboardingState: OnboardingRootFeature.State?
        var quizState: QuizFeature.State?
        var dashboardState: DashboardFeature.State?
    }
    
    // MARK: - Action
    enum Action {
        enum Input {
            case appLaunched
        }
        enum Internal {
            case checkOnboardingState
            case setOnboardingState(Bool)
            case checkQuizState
            case setQuizState(Bool)
        }
        @CasePathable
        enum Child {
            case onboarding(OnboardingRootFeature.Action)
            case quiz(QuizFeature.Action)
            case dashboard(DashboardFeature.Action)
        }
        case input(Input)
        case `internal`(Internal)
        case child(Child)
    }
    
    // MARK: - Body
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
                // MARK: - Input
            case .input(let action):
                return handleInputAction(action, &state)
                
            case .internal(let action):
                return handleInternalAction(action, &state)
                
            case .child(let action):
                return handleChildAction(action, &state)
            }
        }
        .ifLet(\.onboardingState, action: \.child.onboarding) {
            OnboardingRootFeature()
        }
        .ifLet(\.quizState, action: \.child.quiz) {
            QuizFeature()
        }
        .ifLet(\.dashboardState, action: \.child.dashboard) {
            DashboardFeature()
        }
    }
}

// MARK: - Handlers
private extension AppFeature {
    func handleInputAction(_ action: Action.Input, _ state: inout State) -> Effect<Action> {
        switch action {
        case .appLaunched:
            return .send(.internal(.checkOnboardingState))
        }
    }
    
    func handleInternalAction(_ action: Action.Internal, _ state: inout State) -> Effect<Action> {
        switch action {
        case .checkOnboardingState:
            if services
                .userDefaults
                .bool(forKey: PersistenceKeys.UserDefaults.isOnboardingFinished.rawValue) {
                return .send(.internal(.checkQuizState))
            } else {
                state.onboardingState = .init()
                state.appState = .onboarding
            }
            return .none

        case .setOnboardingState(let bool):
            services
                .userDefaults
                .set(bool, forKey: PersistenceKeys.UserDefaults.isOnboardingFinished.rawValue)
            return .send(.internal(.checkOnboardingState))
            
        case .checkQuizState:
            if services
                .userDefaults
                .bool(forKey: PersistenceKeys.UserDefaults.isQuizFinished.rawValue)
            {
                state.dashboardState = .init()
                state.appState = .dashboard
            } else {
                state.onboardingState = nil
                state.quizState = .init()
                state.appState = .quiz
            }
            return .none

        case .setQuizState(let bool):
            services
                .userDefaults
                .set(bool, forKey: PersistenceKeys.UserDefaults.isQuizFinished.rawValue)
            return .send(.internal(.checkQuizState))
            
        }
    }
    
    func handleChildAction(_ action: Action.Child, _ state: inout State) -> Effect<Action> {
        switch action {
        case .onboarding(.output(let childAction)):
            switch childAction {
            case .closeOnboarding:
                return .send(.internal(.setOnboardingState(true)))
            }
        case .quiz(.output(let childAction)):
            switch childAction {
            case .closeQuiz:
                return .send(.internal(.setQuizState(true)))
            }
        default:
            return .none
        }
    }
}
