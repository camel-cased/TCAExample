//
//  Optional+Extensions.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 03.03.2025.
//

import Foundation

extension Optional where Wrapped == Int {
    func orZero() -> Int {
        if let self {
            return self
        } else {
            return .zero
        }
    }
}

extension Optional {
    var isNil: Bool {
        return self == nil
    }
    var isNotNil: Bool {
        return self != nil
    }
}
