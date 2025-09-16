//
//  DashboardScene.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 04.03.2025.
//

import SwiftUI
import ComposableArchitecture

// MARK: - Mock scene
@ViewAction(for: DashboardFeature.self)
struct DashboardScene: View {
    @Perception.Bindable var store: StoreOf<DashboardFeature>
    
    var body: some View {
        Text("Dashboard")
            .onAppear {
                send(.viewDidLoad)
            }
            .fullScreenCover(item: $store.scope(state: \.paywallState, action: \.child.paywall), content: { store in
                WithPerceptionTracking {
                    PaywallScene(store: store)
                }
            })
        
    }
    
}
