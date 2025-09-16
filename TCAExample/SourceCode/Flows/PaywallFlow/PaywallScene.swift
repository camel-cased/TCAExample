//
//  PaywallScene.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 04.03.2025.
//

import SwiftUI
import ComposableArchitecture

// MARK: - Scene
@ViewAction(for: PaywallFeature.self)
struct PaywallScene: View {
    let store: StoreOf<PaywallFeature>
    
    var body: some View {
        VStack {
            headerImageView
            Spacer()
            startsView
                .padding(.top, 28)
            labelsView
                .padding(.horizontal, 45)
                .padding(.top, 5)
            VStack {
                if store.isLoading {
                    Spacer()
                    ProgressView()
                    Spacer()
                } else {
                    subscriptionsListView
                        .padding(.top, 28)
                }
                Text(Localizables.PaywallScene.subscriptionInfo)
                    .fontWeight(.thin)
                    .padding(.top, 12)
                continueButton
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                
                termsView
                    .padding(.top, 12)
            }
        }
        .padding(.bottom, 22)
        .onAppear {
            send(.viewDidLoad)
        }

    }
    
}

// MARK: - Subviews
private extension PaywallScene {
    var headerImageView: some View {
        Color.clear
            .background(
                Image.paywallBg
                    .resizable()
                    .scaledToFill()
                    .frame(height:UIScreen.main.bounds.height * 0.4)
                    .ignoresSafeArea()
            )
            .overlay {
                closeButton
            }
    }
    
    var closeButton: some View {
        Button(action: {
            send(.closeButtonTapped)
        }, label: {
            VStack {
                HStack {
                    Spacer()
                    Image(systemName: "xmark.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 25, height: 25)
                        .foregroundStyle(.white)
                }
                Spacer()
            }
        })
        .buttonStyle(.plain)
        .padding(.horizontal, 20)
    }
    
    var startsView: some View {
        HStack(spacing: 4) {
            ForEach(0..<5, id: \.self) { _ in
                Image(systemName: "star.fill")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 16, height: 16)
                    .foregroundStyle(.orange)
            }
        }
    }
    
    var labelsView: some View {
        VStack(spacing: 5) {
            Text(Localizables.PaywallScene.title)
                .font(.system(size: 16))

            Text(Localizables.PaywallScene.subtitle)
                .multilineTextAlignment(.center)
                .font(.system(size: 12))
                .foregroundStyle(.gray)
        }
    }
    
    var subscriptionsListView: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 12) {
                WithPerceptionTracking {
                    ForEach(store.subscriptionConfigs, id: \.productId) { config in
                        SubscriptionItemView(
                            isSelected: store.selectedSubscriptionId == config.productId,
                            config: config,
                            hotDealViewHeight: LocalConstants.hotDealViewHeight
                        )
                        .frame(
                            width: UIScreen.main.bounds.width * 0.28,
                            height:  UIScreen.main.bounds.width * 0.31
                            +  LocalConstants.hotDealViewHeight
                        )
                        .contentShape(Rectangle())
                        .onTapGesture {
                            send(.setSelectedSubscriptionId(config.productId))
                        }
                        
                    }
                }

            }
            .padding(.horizontal, 20)
        }
        .scrollIndicators(.hidden)
    }
    
    var continueButton: some View {
        Button {
            send(.continueButtonTapped)
        } label: {
            ZStack {
                Rectangle()
                    .fill(.black)
                    .frame(height: 48)
                
                Text(Localizables.Actions.continue)
                    .foregroundStyle(.white)
            }
            
        }
        .buttonStyle(.plain)
        .disabled(store.selectedSubscriptionId.isNil)
        .opacity(store.selectedSubscriptionId.isNil ? 0.5 : 1)

    }
    
    var termsView: some View {
        HStack(spacing: 8) {
            Text.termsOfUseUrl
                .font(.system(size: 13))
                .tint(.gray)
            Text("|")
                .font(.system(size: 13))
                .foregroundStyle(.gray)
            Text.privacyPolicyUrl
                .font(.system(size: 13))
                .tint(.gray)
        }
    }
}

#Preview {
    PaywallScene(store: .init(initialState: PaywallFeature.State(), reducer: {
        PaywallFeature()
    }))
}

// MARK: - LocalConstants
fileprivate enum LocalConstants {
    static let hotDealViewHeight: CGFloat = 20
}
