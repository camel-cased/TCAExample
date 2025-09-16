//
//  SubscriptionItemView.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 05.03.2025.
//

import SwiftUI

// MARK: - View
struct SubscriptionItemView: View {
    struct Config: Equatable {
        let productId: String
        let price: Double
        let termName: String
        let trialPeriod: Int?
        let renewable: Bool
    }
    let isSelected: Bool
    let config: Config
    let hotDealViewHeight: CGFloat
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Rectangle()
                    .fill(.clear)
                    .border(isSelected ? .black : .gray.opacity(0.6))
                    .frame(height: geometry.size.height - hotDealViewHeight)
                
                VStack {
                    if let trialPeriod = config.trialPeriod {
                        hotDealHeader
                        trialSubscriptionInfoView(trialPeriod)
                        Spacer()
                    } else {
                        VStack(spacing: 12) {
                            Text(config.termName.capitalized)
                                .fontWeight(.semibold)
                            Text(Localizables.PaywallScene.priceDollars(config.price))
                        }
                        .padding(.top, 22)
                        
                        Spacer()
                        
                        Text(
                            config.renewable ?
                            Localizables.PaywallScene.billedPer(config.termName) :
                            Localizables.PaywallScene.oneTimePayment
                        )
                            .padding(.top, 12)
                            .font(.system(size: 12))
                            .fontWeight(.thin)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 14)
                            .padding(.bottom, 12)
                        
                        Spacer()
                    }
                }
                
                if isSelected {
                    selectionOverlay
                        .frame(height: geometry.size.height - hotDealViewHeight)
                }
            }
        }
    }
}

// MARK: - Subviews
private extension SubscriptionItemView {
    var selectionOverlay: some View {
        Rectangle()
            .fill(.black.opacity(0.05))
    }
    
    var hotDealHeader: some View {
        ZStack {
            Rectangle()
                .fill(.black)
                .frame(height: 23)
            Text(Localizables.PaywallScene.hotDeal.uppercased())
                .font(.system(size: 10))
                .fontWeight(.bold)
                .foregroundStyle(.white)
        }
    }
    
    func trialSubscriptionInfoView(_ trialPeriod: Int) -> some View {
        VStack {
            VStack(spacing: 6) {
                Text(Localizables.PaywallScene.tryDays(trialPeriod).uppercased())
                    .fontWeight(.thin)
                    .font(.system(size: 16))
                Text(Localizables.PaywallScene.forFree.uppercased())
                    .fontWeight(.semibold)
                    .font(.system(size: 16))
            }
            
            Text(Localizables.PaywallScene.thenSum(config.price, period: config.termName))
                .padding(.top, 12)
                .font(.system(size: 12))
                .fontWeight(.thin)
                .multilineTextAlignment(.center)
        }
    }
}
