//
//  AnyPublisher+Extensions.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 04.03.2025.
//

import Foundation
import Combine

// MARK: - asVoid
extension AnyPublisher {
    func asVoid() -> AnyPublisher<Void, Never> {
        self
            .map { _ in Void() }
            .replaceError(with: Void())
            .eraseToAnyPublisher()
    }
}

// MARK: - bools
extension AnyPublisher where Output == Bool {
    func falseOnly() -> AnyPublisher<Bool, Failure> {
        self
            .filter { !$0 }
            .eraseToAnyPublisher()
    }
    func trueOnly() -> AnyPublisher<Bool, Failure> {
        self
            .filter { $0 }
            .eraseToAnyPublisher()
    }
}
