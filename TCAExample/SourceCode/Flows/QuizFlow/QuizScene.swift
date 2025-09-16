//
//  QuizScene.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 03.03.2025.
//

import SwiftUI
import ComposableArchitecture

// MARK: - Scene
@ViewAction(for: QuizFeature.self)
struct QuizScene: View {
    @Perception.Bindable var store: StoreOf<QuizFeature>
    
    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()
            if store.isShowingLoader {
                ProgressView()
                    .progressViewStyle(.circular)
                    .controlSize(.large)
            } else {
                if
                    let selectedQuizIndex = store.currentQuizConfigIndex,
                    let selectedQuizConfig = store.quizConfigs[safe: selectedQuizIndex]
                {
                    VStack {
                        headerView(selectedQuizConfig)
                        WithPerceptionTracking {
                            tabView
                                .padding(.top)
                        }
                        continueButton
                        
                        Spacer()
                    }
                } else {
                    EmptyView()
                }
            }
        }
        .onAppear {
            send(.viewDidLoad)
        }
    }
}

// MARK: - Subviews
private extension QuizScene {
    var backButton: some View {
        Button {
            send(.backButtonTapped)
        } label: {
            Image(systemName: "chevron.left")
        }
        .buttonStyle(.plain)
    }
    
    func headerView(_ config: QuizStepConfig) -> some View {
        ZStack {
            HStack {
                backButton
                Spacer()
            }
            .hidden(store.currentQuizConfigIndex.orZero() == 0)
            Text(config.screenTitle)
                .font(.system(size: 14))
            Spacer()
        }
        .padding(.horizontal, 20)
    }
    
    var tabView: some View {
        TabView(selection: $store.currentQuizConfigIndex.sending(\.view.setSelectedQuizConfigIndex)) {
            
            ForEach(Array(store.quizConfigs.enumerated()), id: \.offset) { index, config in
                WithPerceptionTracking {
                    VStack(alignment: .leading) {
                        Text(config.title)
                            .font(.system(size: 26))
                            .padding(.top, 16)
                        if let subtitle = config.subtitle {
                            Text(subtitle)
                                .font(.system(size: 14))
                                .padding(.top, 4)
                        }
                        
                        Group {
                            switch config.itemType {
                            case .grid(let gridConfigs):
                                gridQuizView(gridConfigs, config: config)

                            case .list(let listConfigs):
                                listQuizView(listConfigs)
                            }
                        }
                        .padding(.top, 24)
                        
                    }
                    // Disabling the tabView's horizontal scroll
                    .gesture(DragGesture())
                    .tag(index)
                    .padding(.horizontal)
                }
            }
            
        }
        
        .tabViewStyle(.page(indexDisplayMode: .never))
    }
    
    func listQuizView(_ configs: [QuizListItemView.Config]) -> some View {
        ScrollView {
            WithPerceptionTracking {
                LazyVStack {
                    ForEach(configs, id: \.id) { itemConfig in
                        QuizListItemView(isSelected: store.selectedItemsIDS.contains(itemConfig.id) ,config: itemConfig)
                            .contentShape(Rectangle())
                            .onTapGesture {
                                send(.selectedQuizItem(itemConfig.id))
                            }
                    }
                }
            }
        }
        .scrollIndicators(.hidden)
    }
    
    func gridQuizView(_ gridConfigs: [QuizGridItemView.Config], config: QuizStepConfig) -> some View {
        GeometryReader { geometry in
            ScrollView {
                WithPerceptionTracking {
                    LazyVGrid(
                        columns: [
                            .init(.adaptive(
                                minimum: (geometry.frame(in: .global).width / CGFloat(config.gridColumnsCount.orZero())) - 20,
                                maximum: .infinity
                            )
                            )
                        ]
                    ) {
                        ForEach(gridConfigs, id: \.id) { itemConfig in
                            QuizGridItemView(isSelected: store.selectedItemsIDS.contains(itemConfig.id), config: itemConfig)
                                .frame(maxWidth: .infinity)
                                .frame(height: (geometry.frame(in: .global).width / CGFloat(config.gridColumnsCount.orZero())) - 20)
                                .contentShape(Rectangle())
                                .onTapGesture {
                                    send(.selectedQuizItem(itemConfig.id))
                                }
                        }
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
    }
    
    var continueButton: some View {
        Button {
            send(.continueButtonTapped)
        } label: {
            ZStack {
                Rectangle()
                    .fill(.black)
                
                Text("Continue")
                    .foregroundStyle(.white)
            }
        }
        .frame(height: 48)
        .buttonStyle(.plain)
        .padding()
    }
}

#Preview {
    QuizScene(store: .init(initialState: QuizFeature.State(), reducer: {
        QuizFeature()
    }))
}
