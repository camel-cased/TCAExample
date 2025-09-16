//
//  QuizListItemView.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 04.03.2025.
//

import SwiftUI

// MARK: - View
struct QuizListItemView: View {
    struct Config: Equatable {
        let id: String
        let title: String
        let subtitle: String?
    }
    let isSelected: Bool
    let config: Config
    
    var body: some View {
        ZStack {
            Rectangle()
                .fill(Color.clear)
                .border(isSelected ? .black : .gray.opacity(0.6), width: 1)
                .frame(height: 72)
            
            HStack {
                labels
                Spacer()
                checkmarkView
            }
            .padding(.horizontal, 20)
        }
    }
}

// MARK: - Subviews
private extension QuizListItemView {
    var labels: some View {
        VStack(alignment: .leading) {
            Text(config.title)
                .font(.system(size: 13))
                .fontWeight(.semibold)
            if let subtitle = config.subtitle {
                Text(subtitle)
                    .font(.system(size: 14))
            }
        }
    }
    
    var checkmarkView: some View {
        if isSelected {
            ZStack {
                Rectangle()
                    .fill(.black)
                    .frame(width: 20, height: 20)
                
                Image(systemName: "checkmark")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 10, height: 10)
                    .foregroundStyle(.white)
            }
            .eraseToAnyView()

        } else {
            Rectangle()
                .fill(.clear)
                .frame(width: 20, height: 20)
                .border(.gray.opacity(0.6), width: 1)
                .eraseToAnyView()
        }
    }
}
