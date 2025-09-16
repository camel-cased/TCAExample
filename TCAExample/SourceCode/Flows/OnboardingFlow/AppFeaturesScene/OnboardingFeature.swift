//
//  OnboardingFeature.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import SwiftUI
import ComposableArchitecture

// MARK: - OnboardingConfig
struct OnboardingConfig: Equatable {
    let title: String
    let subtitle: String
    let image: Image
    
    static func makeDefaultConfigs() -> [Self] {
        return [
            .init(title: "Your Personal Stylist", subtitle: "who matches you perfectly", image: .appFeatureStep1),
            .init(title: "Curated outfits", subtitle: "of high quality and multiple brands", image: .appFeatureStep2),
            .init(title: "Weekly Outfit Selections", subtitle: "hand-picked by your stylist", image: .appFeatureStep3)
        ]
    }
}

// MARK: - Store
@Reducer
struct OnboardingFeature {
    
    @ObservableState
    struct State: Equatable {
        var stepConfigs: [OnboardingConfig] = OnboardingConfig.makeDefaultConfigs()
        var selectedStepIndex: Int = 0
    }
    
    enum Action: ViewAction {
        @CasePathable
        enum View {
            case setSelectedIndex(Int)
            case takeQuizButtonTapped
        }
        enum Output {
            case finishAppFeatures
        }
        case view(View)
        case output(Output)
    }
    
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .view(let action):
                return handleViewAction(action, &state)
            default:
                return .none
            }
        }
    }
}

// MARK: - Handlers
private extension OnboardingFeature {
    func handleViewAction(_ action: Action.View, _ state: inout State) -> Effect<Action> {
        switch action {
        case .setSelectedIndex(let index):
            withAnimation {
                state.selectedStepIndex = index
            }
        case .takeQuizButtonTapped:
            return .send(.output(.finishAppFeatures))
        }
        
        return .none
    }
}
