//
//  QuizDTO.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 02.03.2025.
//

import Foundation
import SwiftUI

/*
 - Let's assume these items are rather info we'll pass to the backend when user completes the quiz than just a mocked UI to engage the user into interacting with the app
 - Let's assume thats a codable struct we'll get from the backend
 - This may be improved but that's the scalable approach I can stick to given the information I have. You can add as many screens as you need with dynamic screen titles, subtitles and cells. There are some constraints due to lack of information, such as:
 1 - colors can only be used on grid type
 2 - item subtitles are only allowed on list items
 
- Ideally should be groomed with Lead, PM and CTO to specify other constraints and requirements
 */
enum QuizLayoutType: String {
    case list
    case grid
}

struct QuizDTO {
    let typeName: String
    let title: String
    let subtitle: String?
    let layoutType: QuizLayoutType
    let gridColumnsCount: Int?
    let items: [QuizItemDTO]
}

struct QuizItemDTO {
    let id: String = UUID().uuidString
    let title: String
    let subtitle: String?
    // For this one I'd use String to get Data from and create an image, but for testing purposes I'll just stick to Image type
    let imageUrl: Image?
    // For this one I'd use String hex to get color from it, but for testing purposes I'll just stick to Color type
    let colorHex: Color?
}

// Will be used to POST user selection later
struct QuizSelectionDTO {
    let selectedQuizItemsIDs: [String]
}

// Mocked data
extension QuizDTO {
    static func defaultValues() -> [QuizDTO] {
        return [
            // List item
            QuizDTO(
                typeName: "Lifestyle & Interests",
                title: "What’d you like our stylists to focus on?",
                subtitle: "We offer services via live-chat mode.",
                layoutType: .list,
                gridColumnsCount: nil,
                items: [
                    .init(title: "Reinvent wardrobe", subtitle: "to discover fresh outfit ideas", imageUrl: nil, colorHex: nil),
                    .init(title: "Define color palette", subtitle: "to enhance my natural features", imageUrl: nil, colorHex: nil)
                ]
            ),
            // Grid item 1
            QuizDTO(
                typeName: "Style preferences",
                title: "Which style best represents you?",
                subtitle: nil,
                layoutType: .grid,
                gridColumnsCount: 2,
                items: [
                    .init(title: "Casual", subtitle: nil, imageUrl: .init("casual"), colorHex: nil),
                    .init(title: "Boho", subtitle: nil, imageUrl: .init("boho"), colorHex: nil),
                    .init(title: "classy", subtitle: nil, imageUrl: .init("classy"), colorHex: nil)
                ]
            ),
            // Grid item 2
            QuizDTO(
                typeName: "Style preferences",
                title: "Choose favourite colors",
                subtitle: nil,
                layoutType: .grid,
                gridColumnsCount: 3,
                items: [
                    .init(title: "Blue", subtitle: nil, imageUrl: nil, colorHex: .blue),
                    .init(title: "Red", subtitle: nil, imageUrl: nil, colorHex: .red),
                    .init(title: "Yellow", subtitle: nil, imageUrl: nil, colorHex: .yellow),
                    .init(title: "Green", subtitle: nil, imageUrl: nil, colorHex: .green),
                    .init(title: "Purple", subtitle: nil, imageUrl: nil, colorHex: .purple),
                    .init(title: "Gray", subtitle: nil, imageUrl: nil, colorHex: .gray)
                ]
            )
        ]
    }
}
