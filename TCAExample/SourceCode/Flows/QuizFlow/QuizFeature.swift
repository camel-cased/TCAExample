//
//  QuizFeature.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import SwiftUI
import ComposableArchitecture
import Combine

enum QuizItemLayout: Equatable {
    case list([QuizListItemView.Config])
    case grid([QuizGridItemView.Config])
}

struct QuizStepConfig: Equatable {
    let screenTitle: String
    let title: String
    let subtitle: String?
    let gridColumnsCount: Int?
    var itemType: QuizItemLayout
}

// MARK: - Store
@Reducer
struct QuizFeature {
    
    // MARK: - Dependencies
    @Dependency(\.useCases) var useCases
    
    // MARK: - State
    @ObservableState
    struct State: Equatable {
        var isShowingLoader = false
        var currentQuizConfigIndex: Int?
        var selectedItemsIDS = Set<String>()
        var quizConfigs: [QuizStepConfig] = []
    }
    
    // MARK: - Action
    enum Action: ViewAction {
        enum Output {
            case closeQuiz
        }
        enum Internal {
            case loadingStateChanged(Bool)
            case loadQuizData
            case requestFailed
            case prepareQuizModels([QuizDTO])
        }
        @CasePathable
        enum View {
            case viewDidLoad
            case continueButtonTapped
            case backButtonTapped
            case setSelectedQuizConfigIndex(Int?)
            case selectedQuizItem(String)
        }
        case output(Output)
        case view(View)
        case `internal`(Internal)
    }
    
    // MARK: - Body
    var body: some Reducer<State, Action> {
        Reduce { state, action in
            switch action {
            case .view(let action):
                return handleViewAction(action, &state)
            case .internal(let action):
                return handleInternalAction(action, &state)
            default:
                return .none
            }
        }
    }
}

// MARK: - Handlers
private extension QuizFeature {
    func handleViewAction(_ action: Action.View, _ state: inout State) -> Effect<Action> {
        switch action {
        case .viewDidLoad:
            return .send(.internal(.loadQuizData))
        case .continueButtonTapped:
            if
                let currentIndex = state.currentQuizConfigIndex,
                currentIndex + 1 <= state.quizConfigs.indices.last.orZero() {
                withAnimation {
                    state.currentQuizConfigIndex = currentIndex + 1
                }
                return .none
            } else {
                return .send(.output(.closeQuiz))
            }
        case .backButtonTapped:
            guard
                let currentIndex = state.currentQuizConfigIndex,
                currentIndex - 1 >= 0
            else { return .none }
            withAnimation {
                state.currentQuizConfigIndex = currentIndex - 1
            }
            return .none
        case .setSelectedQuizConfigIndex(_):
            return .none
        case .selectedQuizItem(let id):
            if state.selectedItemsIDS.contains(id) {
                state.selectedItemsIDS.remove(id)
            } else {
                state.selectedItemsIDS.insert(id)
            }
            return .none
        }
    }
    
    func handleInternalAction(_ action: Action.Internal, _ state: inout State) -> Effect<Action> {
        switch action {
        case .loadingStateChanged(let bool):
            state.isShowingLoader = bool
            return .none
            
        case .loadQuizData:
            state.isShowingLoader = true
            return .publisher {
                useCases
                    .quizUseCase
                    .loadQuizData()
                    .map { .internal(.prepareQuizModels($0)) }
                    .replaceError(with: .internal(.requestFailed))
            }
        case .requestFailed:
            // show an error or smth
            return .none
        case .prepareQuizModels(let array):
            let configs = prepareQuizStepConfigs(from: array, state: &state)
            
            state.quizConfigs = configs
            state.isShowingLoader = false
            if state.quizConfigs.isNotEmpty {
                state.currentQuizConfigIndex = 0
            }
            return .none
        }
    }
    
    // MARK: - Private
    func prepareQuizStepConfigs(from dtos: [QuizDTO], state: inout State) -> [QuizStepConfig] {
        return dtos.map { dto in
            QuizStepConfig(
                screenTitle: dto.typeName,
                title: dto.title,
                subtitle: dto.subtitle,
                gridColumnsCount: dto.gridColumnsCount,
                itemType: {
                    switch dto.layoutType {
                    case .list:
                        return .list(
                            dto.items.map {
                                QuizListItemView.Config(
                                    id: $0.id,
                                    title: $0.title,
                                    subtitle: $0.subtitle
                                )
                            })
                    case .grid:
                        return .grid(
                            dto.items.map {
                                QuizGridItemView.Config(
                                    id: $0.id,
                                    title: $0.title,
                                    image: $0.imageUrl,
                                    color: $0.colorHex
                                )
                            })
                    }
                }()
            )
        }
    }
    
    
}
