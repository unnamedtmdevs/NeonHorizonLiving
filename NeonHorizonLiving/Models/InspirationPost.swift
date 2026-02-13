//
//  InspirationPost.swift
//  NeonHorizonLiving
//
//  Model for inspirational content feed
//

import Foundation

struct InspirationPost: Identifiable, Codable, Equatable {
    var id: UUID
    var title: String
    var content: String
    var category: Category
    var author: String
    var publishedDate: Date
    var isFavorite: Bool
    
    enum Category: String, Codable, CaseIterable {
        case motivation = "Motivation"
        case mindfulness = "Mindfulness"
        case productivity = "Productivity"
        case wellness = "Wellness"
        case success = "Success"
        case inspiration = "Inspiration"
        
        var iconName: String {
            switch self {
            case .motivation: return "bolt.fill"
            case .mindfulness: return "leaf.fill"
            case .productivity: return "chart.bar.fill"
            case .wellness: return "heart.fill"
            case .success: return "trophy.fill"
            case .inspiration: return "lightbulb.fill"
            }
        }
    }
    
    init(
        id: UUID = UUID(),
        title: String,
        content: String,
        category: Category = .inspiration,
        author: String = "Neon Horizon",
        publishedDate: Date = Date(),
        isFavorite: Bool = false
    ) {
        self.id = id
        self.title = title
        self.content = content
        self.category = category
        self.author = author
        self.publishedDate = publishedDate
        self.isFavorite = isFavorite
    }
}
