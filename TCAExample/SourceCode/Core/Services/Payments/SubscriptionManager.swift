//
//  SubscriptionManager.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 05.03.2025.
//

import Foundation
import Combine

// MARK: - Subscription manager
protocol SubscriptionManager {
    func checkSubscriptionStatus() -> AnyPublisher<Bool, Never>
    func fetchProducts() -> AnyPublisher<[StoreProduct], Error>
}

struct SubscriptionManagerImpl: SubscriptionManager {
    
    init() {
        // Init SDKs such as RevenueCat...
        // Note: RevenueCat requires a userID to be initialized therefore the subscriptionManager should be architectured accordingly
    }

    func checkSubscriptionStatus() -> AnyPublisher<Bool, Never>{
        return Future<Bool, Never> { observer in
            observer(.success(false))
        }
        .delay(for: 1, scheduler: DispatchQueue.main)
        .eraseToAnyPublisher()
    }
    
    func fetchProducts() -> AnyPublisher<[StoreProduct], Error> {
        return Future<[StoreProduct], Error> { observer in
            observer(.success(StoreProduct.defaultValues()))
        }
        .delay(for: .seconds(2), scheduler: DispatchQueue.main)
        .eraseToAnyPublisher()
    }
}
