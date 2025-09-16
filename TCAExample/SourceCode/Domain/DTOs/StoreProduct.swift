//
//  StoreProduct.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 04.03.2025.
//

import Foundation

// Should be SK products from Revenue cat or smth similar therefore should be moved outside of domain layer. We'll keep it here for now
struct StoreProduct {
    let id = UUID().uuidString
    let price: Double
    let termName: String
    // Assume it's in days
    let trialPeriod: Int?
    let renewable: Bool
    
    static func defaultValues() -> [Self] {
        return [
            .init(price: 29.99, termName: "monthly", trialPeriod: 3, renewable: true),
            .init(price: 59.99, termName: "quarterly", trialPeriod: nil, renewable: true),
            .init(price: 99.99, termName: "lifetime", trialPeriod: nil, renewable: false),
        ]
    }
}
