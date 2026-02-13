//
//  Hobby.swift
//  NeonHorizonLiving
//
//  Model for hobby tracking
//

import Foundation

struct Hobby: Identifiable, Codable, Equatable {
    var id: UUID
    var name: String
    var category: Category
    var description: String
    var startedDate: Date
    var totalHoursSpent: Double
    var sessionsCount: Int
    var lastPracticed: Date?
    var icon: String
    
    enum Category: String, Codable, CaseIterable {
        case creative = "Creative"
        case physical = "Physical"
        case intellectual = "Intellectual"
        case social = "Social"
        case technical = "Technical"
        case other = "Other"
        
        var iconName: String {
            switch self {
            case .creative: return "paintbrush.fill"
            case .physical: return "figure.run"
            case .intellectual: return "book.fill"
            case .social: return "person.2.fill"
            case .technical: return "wrench.and.screwdriver.fill"
            case .other: return "star.fill"
            }
        }
    }
    
    init(
        id: UUID = UUID(),
        name: String,
        category: Category = .other,
        description: String = "",
        startedDate: Date = Date(),
        totalHoursSpent: Double = 0,
        sessionsCount: Int = 0,
        lastPracticed: Date? = nil,
        icon: String = "star.fill"
    ) {
        self.id = id
        self.name = name
        self.category = category
        self.description = description
        self.startedDate = startedDate
        self.totalHoursSpent = totalHoursSpent
        self.sessionsCount = sessionsCount
        self.lastPracticed = lastPracticed
        self.icon = icon
    }
}

struct HobbySession: Identifiable, Codable {
    var id: UUID
    var hobbyId: UUID
    var date: Date
    var duration: Double
    var notes: String
    
    init(
        id: UUID = UUID(),
        hobbyId: UUID,
        date: Date = Date(),
        duration: Double,
        notes: String = ""
    ) {
        self.id = id
        self.hobbyId = hobbyId
        self.date = date
        self.duration = duration
        self.notes = notes
    }
}
