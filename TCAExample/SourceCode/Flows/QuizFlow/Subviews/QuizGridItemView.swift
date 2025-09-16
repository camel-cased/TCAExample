//
//  QuizGridItemView.swift
//  TCAExample
//
//  Created by Oleksandr Kabanov on 04.03.2025.
//

import SwiftUI

// MARK: - View
struct QuizGridItemView: View {
    struct Config: Equatable {
        let id: String
        let title: String
        let image: Image?
        let color: Color?
    }
    let isSelected: Bool
    let config: Config
    
    var body: some View {
        ZStack {
            Rectangle()
                .fill(.clear)
                .border(isSelected ? .black : .gray.opacity(0.6), width: 1)
            if isSelected {
                HStack {
                    Spacer()
                    VStack {
                        checkmarkView
                        Spacer()
                    }
                }
                .padding(.top, 11)
                .padding(.trailing, 11)
            }
            itemView
        }
    }
}

// MARK: - Subviews
extension QuizGridItemView {
    var checkmarkView: some View {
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
    }
    
    var itemView: some View {
        GeometryReader { geometry in
            VStack {
                if let image = config.image {
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: geometry.size.width * 0.6, height: geometry.size.width * 0.6)
                    
                } else if let color = config.color {
                    color
                        .frame(width: geometry.size.width * 0.2, height: geometry.size.width * 0.2)
                }
                Text(config.title)
                    .fontWeight(isSelected ? .semibold : .regular)
            }
            .position(x: geometry.size.width * 0.5, y: geometry.size.height * 0.5)
        }
    }
}
