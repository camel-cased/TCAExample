//
//  DashboardFeature.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import Foundation
import ComposableArchitecture

// MARK: - Reducer
@Reducer
struct DashboardFeature {
    
    // MARK: - Dependencies
    @Dependency(\.services) var services
    
    // MARK: - State
    @ObservableState
    struct State: Equatable {
        @Presents var paywallState: PaywallFeature.State?
    }
    
    // MARK: - Action
    enum Action: ViewAction {
        enum View {
            case viewDidLoad
        }
        enum Internal {
            case checkSubscription
            case showPaywall
        }
        @CasePathable
        enum Child {
            case paywall(PresentationAction<PaywallFeature.Action>)
        }
        case view(View)
        case child(Child)
        case `internal`(Internal)
    }
    
    // MARK: - Body
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .view(let action):
                return handleViewAction(action, &state)
            case .child(let action):
                return handleChildAction(action, &state)
            case .internal(let action):
                return handleInternalAction(action, &state)
            }
        }
        .ifLet(\.$paywallState, action: \.child.paywall) {
            PaywallFeature()
        }
    }
}

// MARK: - Handlers
private extension DashboardFeature {
    func handleViewAction(_ action: Action.View, _ state: inout State) -> Effect<Action> {
        switch action {
        case .viewDidLoad:
            return .send(.internal(.checkSubscription))
        }
    }
    
    func handleChildAction(_ action: Action.Child, _ state: inout State) -> Effect<Action> {
        switch action {
        case .paywall(.dismiss):
            state.paywallState = nil
            return .none
        case .paywall(.presented(.output(.dismiss))):
            state.paywallState = nil
            return .none
        case .paywall(.presented(.output(.subscriptionPurchased))):
            state.paywallState = nil
            return .none
        default:
            return .none
        }
    }
    
    func handleInternalAction(_ action: Action.Internal, _ state: inout State) -> Effect<Action> {
        switch action {
        case .checkSubscription:
            return .publisher {
                services
                    .subscription
                    .checkSubscriptionStatus()
                    .falseOnly()
                    .asVoid()
                    .map { .internal(.showPaywall) }
            }
        case .showPaywall:
            state.paywallState = .init()
            return .none
        }
    }

}
