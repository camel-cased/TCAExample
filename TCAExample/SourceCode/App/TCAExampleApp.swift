//
//  TCAExampleApp.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import SwiftUI
import ComposableArchitecture

@main
struct TCAExampleApp: App {
    let store = Store(initialState: AppFeature.State(appState: .onboarding)) {
        AppFeature()
    }
    
    var body: some Scene {
        WindowGroup {
            AppScene(store: store)
            // Could be replaced with with AppDelegateProxy as-well
                .onAppear { store.send(.input(.appLaunched)) }
        }
    }
}
