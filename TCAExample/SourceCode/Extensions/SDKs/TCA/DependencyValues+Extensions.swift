//
//  DependencyValues+Extensions.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import Foundation
import ComposableArchitecture

extension DependencyValues {
    var services: ServiceFactory {
        get { self[ServiceFactoryKey.self] }
        set { self[ServiceFactoryKey.self] = newValue }
    }
    var useCases: UseCasePaths {
        get { self[UseCasePathsKey.self] }
        set { self[UseCasePathsKey.self] = newValue}
    }
    private enum ServiceFactoryKey: DependencyKey {
        static let liveValue: ServiceFactory = ServiceFactoryImpl()
    }
    private enum UseCasePathsKey: DependencyKey {
        static let liveValue: UseCasePaths = UseCasePathsImpl()
    }
}

