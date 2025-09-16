//
//  PaywallFeature.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import SwiftUI
import ComposableArchitecture


// MARK: - Store
@Reducer
struct PaywallFeature {
    
    // MARK: - Dependencies
    @Dependency(\.services) var services 
    
    // MARK: - State
    @ObservableState
    struct State: Equatable {
        var continueButtonEnabled: Bool {
            return selectedSubscriptionId.isNotNil
        }
        var selectedSubscriptionId: String?
        var subscriptionConfigs: [SubscriptionItemView.Config] = []
        var isLoading: Bool = false
    }
    
    // MARK: - Action
    enum Action: ViewAction {
        enum Output {
            case subscriptionPurchased
            case dismiss
        }
        enum Internal {
            case loadSubscriptions
            case processSubscriptions([StoreProduct])
            case requestFailed
        }
        enum View {
            case viewDidLoad
            case closeButtonTapped
            case setSelectedSubscriptionId(String)
            case continueButtonTapped
        }
        case `internal`(Internal)
        case view(View)
        case output(Output)
    }
    
    // MARK: - Reducer
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .internal(let action):
                return handleInternalAction(action, &state)
            case .view(let action):
                return handleViewAction(action, &state)
            default:
                return .none
            }
        }
    }
}

// MARK: - Handlers
private extension PaywallFeature {
    func handleViewAction(_ action: Action.View, _ state: inout State) -> Effect<Action>  {
        switch action {
        case .viewDidLoad:
            return .send(.internal(.loadSubscriptions))
        case .closeButtonTapped:
            return .send(.output(.dismiss))
        case .continueButtonTapped:
            return .send(.output(.subscriptionPurchased))
        case .setSelectedSubscriptionId(let id):
            withAnimation(.linear(duration: 0.2)) {
                state.selectedSubscriptionId = id
            }
            return .none
        }
    }
    
    func handleInternalAction(_ action: Action.Internal, _ state: inout State) -> Effect<Action>  {
        switch action {
        case .loadSubscriptions:
            state.isLoading = true
            return .publisher {
                services
                    .subscription
                    .fetchProducts()
                    .map { .internal(.processSubscriptions($0)) }
                    .replaceError(with: .internal(.requestFailed))
            }
        case .requestFailed:
            return .none
        case .processSubscriptions(let products):
            state.subscriptionConfigs = products.map {
                SubscriptionItemView.Config(
                    productId: $0.id,
                    price: $0.price,
                    termName: $0.termName,
                    trialPeriod: $0.trialPeriod,
                    renewable: $0.renewable
                )
            }
            state.selectedSubscriptionId = state.subscriptionConfigs.first?.productId
            state.isLoading = false
            return .none
        }
    }
}

