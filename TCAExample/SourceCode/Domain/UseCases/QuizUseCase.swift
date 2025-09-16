//
//  QuizUseCase.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 05.03.2025.
//

import Foundation
import Combine

// Ideally should incapsulate on Repository protocol or smth like that but we'll skip that part for testing purposes
protocol QuizUseCase {
    func loadQuizData() -> AnyPublisher<[QuizDTO], Error>
    func sendSelection(_ ids: [String]) -> AnyPublisher<Bool, Error>
}

struct QuizUseCaseImpl: QuizUseCase {
    
    func loadQuizData() -> AnyPublisher<[QuizDTO], Error> {
        return Future<[QuizDTO], Error> { observer in
            observer(.success(QuizDTO.defaultValues()))
        }
        // Imitate the ongoing request
        .delay(for: .seconds(2), scheduler: DispatchQueue.main)
        .eraseToAnyPublisher()

    }
    
    // Unused, no time for this one 
    func sendSelection(_ ids: [String]) -> AnyPublisher<Bool, Error> {
        return Future<Bool, Error> { observer in
            observer(.success(true))
        }
        // Imitate the ongoing request
        .delay(for: .seconds(2), scheduler: DispatchQueue.main)
        .eraseToAnyPublisher()
    }
}
