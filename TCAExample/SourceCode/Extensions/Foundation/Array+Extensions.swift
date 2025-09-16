//
//  Array+Extensions.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 03.03.2025.
//

import Foundation

// MARK: - SafeIndex
extension Array {
    subscript(safe index: Int) -> Element? {
        guard index >= 0, index < count else { return nil }
        return self[index]
    }
    
    var isNotEmpty: Bool {
        return !isEmpty
    }
}
