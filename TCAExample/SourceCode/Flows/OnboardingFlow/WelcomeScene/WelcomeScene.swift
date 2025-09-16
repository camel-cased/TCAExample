//
//  WelcomeScene.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import SwiftUI
import ComposableArchitecture

// MARK: - Scene
@ViewAction(for: WelcomeFeature.self)
struct WelcomeScene: View {
    let store: StoreOf<WelcomeFeature>
    
    var body: some View {
        backgroundLayerView {
            gradientLayerView {
                VStack(alignment: .leading) {
                    Spacer()
                    Text(Localizables.WelcomeScene.title)
                        .font(.system(size: 40))
                        .foregroundStyle(.white)
                    continueButton
                        .padding(.top, 61)

                }
                .padding(20)
            }
        }
    }
}

// MARK: - Subviews
private extension WelcomeScene {
    func backgroundLayerView<Content: View>(_ transform: () -> Content) -> some View {
        ZStack {
            Image.welcomeSceneBG
                .resizable()
                .ignoresSafeArea()

            transform()
        }
    }
    
    func gradientLayerView<Content: View>(_ transform: () -> Content) -> some View {
        ZStack {
            VStack {
                Spacer()
                LinearGradient(
                    gradient: Gradient(colors: [.black, .black.opacity(0.9), .clear]),
                    startPoint: .bottom,
                    endPoint: .top
                )
                .frame(height: 500)
            }
            .ignoresSafeArea()
            transform()
        }
    }
    
    var continueButton: some View {
        Button {
            send(.continueButtonTapped)
        } label: {
            ZStack {
                Rectangle()
                    .fill(.white)
                    .frame(height: 48)
                Text(Localizables.Actions.continue)
            }
                
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    WelcomeScene(store: Store(initialState: WelcomeFeature.State(), reducer: {
        WelcomeFeature()
    }))
}
