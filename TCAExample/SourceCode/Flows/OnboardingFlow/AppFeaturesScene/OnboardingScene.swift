//
//  OnboardingScene.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import SwiftUI
import ComposableArchitecture

// MARK: - Scene
@ViewAction(for: OnboardingFeature.self)
struct OnboardingScene: View {
    @Perception.Bindable var store: StoreOf<OnboardingFeature>
    
    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()
            
            VStack {
                WithPerceptionTracking {
                    tabView
                        .padding(.top)
                }
                pageIndicator
                    .padding(.top, 16)
                takeQuizButton
                    .padding(.top, 50)
                    .padding(.horizontal, 20)
                    .padding(.bottom)
                
                Text.legalAgreementUrls
                    .fixedSize(horizontal: false, vertical: true)
                    .font(.system(size: 13))
                    .padding(.horizontal, 20)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.gray)
                    .tint(.black)
                    .padding(.top, 16)
            }
        }
        .navigationBarBackButtonHidden()
        .interactiveDismissDisabled()
    }
}

// MARK: - Subviews
private extension OnboardingScene {
    var tabView: some View {
        TabView(selection: $store.selectedStepIndex.sending(\.view.setSelectedIndex)) {
            WithPerceptionTracking {
                ForEach(Array(store.stepConfigs.enumerated()), id: \.offset) { index, config in
                    WithPerceptionTracking {
                        VStack {
                            Text(config.title)
                                .font(.title)
                            Text(config.subtitle)
                                .font(.title2)
                            
                            config.image
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity)
                                .padding(.top, 45)
                        }
                        .tag(index)
                    }
                }
            }
        }
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
    }
    
    var pageIndicator: some View {
        HStack {
            WithPerceptionTracking {
                ForEach(0..<store.stepConfigs.count, id: \.self) { index in
                    WithPerceptionTracking {
                        ZStack {
                            Circle()
                                .fill(index == store.selectedStepIndex ? Color.black : Color.gray)
                                .frame(width: 10)
                                .padding(.horizontal, 3)
                            
                            if index == store.selectedStepIndex {
                                Circle()
                                    .stroke(Color.black, lineWidth: 2)
                                    .frame(width: 16)
                            }

                        }
                        .onTapGesture {
                            send(.setSelectedIndex(index))
                        }
                    }
                }
            }
        }
    }
    
    var takeQuizButton: some View {
        Button {
            send(.takeQuizButtonTapped)
        } label: {
            ZStack {
                Rectangle()
                    .fill(Color.black)
                    .frame(height: 60)
                
                Text(Localizables.Actions.takeQuiz)
                    .foregroundStyle(.white)
                    .fontWeight(.bold)
            }
        }
        .buttonStyle(.plain)
    }

}

#Preview {
    OnboardingScene(store: .init(initialState: OnboardingFeature.State(), reducer: {
        OnboardingFeature()
    }))
}
