//
//  OnboardingRootFeature.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import Foundation
import ComposableArchitecture

// MARK: - Feature
@Reducer
struct OnboardingRootFeature {
    
    // MARK: - State
    @ObservableState
    struct State: Equatable {
        @Presents var appFeaturesState: OnboardingFeature.State?
        var welcomeState: WelcomeFeature.State? = .init()
    }
    
    // MARK: - Action
    enum Action {
        enum Output {
            case closeOnboarding
        }
        @CasePathable
        enum Child {
            case welcome(WelcomeFeature.Action)
            case appFeatures(PresentationAction<OnboardingFeature.Action>)
        }
        enum Internal {
            case showAppFeaturesScreen
            case hideAppFeaturesScreen
        }
        case output(Output)
        case child(Child)
        case `internal`(Internal)
    }
    
    // MARK: - Body
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .internal(let action):
                return handleInternalAction(action, &state)
            case .child(let action):
                return handleChildAction(action, &state)
            default:
                return .none
            }
        }
        .ifLet(\.welcomeState, action: \.child.welcome) {
            WelcomeFeature()
        }
        .ifLet(\.$appFeaturesState, action: \.child.appFeatures) {
            OnboardingFeature()
        }
    }
}

// MARK: - Handlers
private extension OnboardingRootFeature {
    func handleInternalAction(_ action: Action.Internal, _ state: inout State) -> Effect<Action> {
        switch action {
        case .showAppFeaturesScreen:
            state.appFeaturesState = .init()
        case .hideAppFeaturesScreen:
            state.appFeaturesState = nil
        }
        return .none
    }
    
    func handleChildAction(_ action: Action.Child, _ state: inout State) -> Effect<Action> {
        switch action {
        case .welcome(.output(let childAction)):
            switch childAction {
            case .finishWelcomeScreen:
                return .send(.internal(.showAppFeaturesScreen))
            }
        case .appFeatures(.dismiss):
            return .send(.internal(.hideAppFeaturesScreen))
        case .appFeatures(.presented(.output(let childAction))):
            switch childAction {
            case .finishAppFeatures:
                return .send(.output(.closeOnboarding))
            }
        default:
            return .none
        }
    }
}

