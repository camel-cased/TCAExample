//
//  WelcomeFeature.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import ComposableArchitecture

@Reducer
struct WelcomeFeature {
    
    @ObservableState
    struct State: Equatable { }
    
    enum Action: ViewAction {
        enum View {
            case continueButtonTapped
        }
        enum Output {
            case finishWelcomeScreen
        }
        case view(View)
        case output(Output)
    }
    
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .view(.continueButtonTapped):
                return .send(.output(.finishWelcomeScreen))
            default:
                return .none
            }
        }
    }
}
