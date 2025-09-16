//
//  OnboardingRootScene.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import SwiftUI
import ComposableArchitecture

struct OnboardingRootScene: View {
    @Perception.Bindable var store: StoreOf<OnboardingRootFeature>
    
    var body: some View {
        WithPerceptionTracking {
            if let store = store.scope(state: \.welcomeState, action: \.child.welcome) {
                WelcomeScene(store: store)
                    .navigationDestination(item: $store.scope(state: \.appFeaturesState, action: \.child.appFeatures)) { store in
                        OnboardingScene(store: store)
                    }
            }
        }
        
    }
}
