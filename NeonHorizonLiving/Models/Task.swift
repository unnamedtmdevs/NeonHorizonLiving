//
//  Task.swift
//  NeonHorizonLiving
//
//  Model for daily planner tasks
//

import Foundation

struct PlannerTask: Identifiable, Codable, Equatable {
    var id: UUID
    var title: String
    var description: String
    var scheduledTime: Date?
    var isCompleted: Bool
    var priority: Priority
    var createdDate: Date
    
    enum Priority: String, Codable, CaseIterable {
        case low = "Low"
        case medium = "Medium"
        case high = "High"
    }
    
    init(
        id: UUID = UUID(),
        title: String,
        description: String = "",
        scheduledTime: Date? = nil,
        isCompleted: Bool = false,
        priority: Priority = .medium,
        createdDate: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.scheduledTime = scheduledTime
        self.isCompleted = isCompleted
        self.priority = priority
        self.createdDate = createdDate
    }
}
