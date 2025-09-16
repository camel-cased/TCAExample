//
//  ServiceFactory.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 05.03.2025.
//

import Foundation

protocol ServiceFactory {
    var userDefaults: UserDefaults { get }
    var subscription: SubscriptionManager { get }
}

struct ServiceFactoryImpl: ServiceFactory {
    var userDefaults: UserDefaults {
        return UserDefaults.standard
    }
    var subscription: SubscriptionManager {
        return SubscriptionManagerImpl()
    }
}
