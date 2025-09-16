//
//  UseCasePaths.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 05.03.2025.
//

import Foundation

protocol UseCasePaths {
    var quizUseCase: QuizUseCase { get }
}

struct UseCasePathsImpl: UseCasePaths {
    var quizUseCase: QuizUseCase { return QuizUseCaseImpl() }
}
