//
//  Goal.swift
//  NeonHorizonLiving
//
//  Model for personal goals
//

import Foundation

struct PersonalGoal: Identifiable, Codable, Equatable {
    var id: UUID
    var title: String
    var description: String
    var category: Category
    var targetDate: Date?
    var createdDate: Date
    var isCompleted: Bool
    var progress: Double
    var milestones: [Milestone]
    
    enum Category: String, Codable, CaseIterable {
        case health = "Health"
        case career = "Career"
        case financial = "Financial"
        case education = "Education"
        case relationship = "Relationship"
        case personal = "Personal"
        
        var iconName: String {
            switch self {
            case .health: return "heart.fill"
            case .career: return "briefcase.fill"
            case .financial: return "dollarsign.circle.fill"
            case .education: return "graduationcap.fill"
            case .relationship: return "person.2.fill"
            case .personal: return "star.fill"
            }
        }
    }
    
    struct Milestone: Identifiable, Codable, Equatable {
        var id: UUID
        var title: String
        var isCompleted: Bool
        var completedDate: Date?
        
        init(
            id: UUID = UUID(),
            title: String,
            isCompleted: Bool = false,
            completedDate: Date? = nil
        ) {
            self.id = id
            self.title = title
            self.isCompleted = isCompleted
            self.completedDate = completedDate
        }
    }
    
    init(
        id: UUID = UUID(),
        title: String,
        description: String = "",
        category: Category = .personal,
        targetDate: Date? = nil,
        createdDate: Date = Date(),
        isCompleted: Bool = false,
        progress: Double = 0,
        milestones: [Milestone] = []
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.category = category
        self.targetDate = targetDate
        self.createdDate = createdDate
        self.isCompleted = isCompleted
        self.progress = progress
        self.milestones = milestones
    }
}
