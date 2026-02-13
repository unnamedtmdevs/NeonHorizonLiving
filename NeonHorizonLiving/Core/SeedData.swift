//
//  SeedData.swift
//  NeonHorizonLiving
//
//  Seed data for debug builds
//

import Foundation

struct SeedData {
    
    // MARK: - Debug Mode Check
    static var isDebug: Bool {
        #if DEBUG
        return true
        #else
        return false
        #endif
    }
    
    // MARK: - Sample Tasks
    static func getSampleTasks() -> [PlannerTask] {
        guard isDebug else { return [] }
        
        let calendar = Calendar.current
        let today = Date()
        
        return [
            PlannerTask(
                title: "Morning Workout",
                description: "30 minutes cardio and stretching",
                scheduledTime: calendar.date(bySettingHour: 7, minute: 0, second: 0, of: today),
                isCompleted: true,
                priority: .high
            ),
            PlannerTask(
                title: "Review Project Proposal",
                description: "Go through the Q1 project proposal and prepare feedback",
                scheduledTime: calendar.date(bySettingHour: 10, minute: 30, second: 0, of: today),
                isCompleted: false,
                priority: .high
            ),
            PlannerTask(
                title: "Grocery Shopping",
                description: "Buy fruits, vegetables, and essentials",
                scheduledTime: calendar.date(bySettingHour: 15, minute: 0, second: 0, of: today),
                isCompleted: false,
                priority: .medium
            ),
            PlannerTask(
                title: "Read for 30 minutes",
                description: "Continue reading 'Atomic Habits'",
                scheduledTime: calendar.date(bySettingHour: 20, minute: 0, second: 0, of: today),
                isCompleted: false,
                priority: .low
            ),
            PlannerTask(
                title: "Call Mom",
                description: "",
                scheduledTime: nil,
                isCompleted: false,
                priority: .medium
            )
        ]
    }
    
    // MARK: - Sample Hobbies
    static func getSampleHobbies() -> [Hobby] {
        guard isDebug else { return [] }
        
        return [
            Hobby(
                name: "Guitar Playing",
                category: .creative,
                description: "Learning acoustic guitar and music theory",
                startedDate: Date().addingTimeInterval(-60 * 60 * 24 * 90), // 90 days ago
                totalHoursSpent: 45.5,
                sessionsCount: 32,
                lastPracticed: Date().addingTimeInterval(-60 * 60 * 24 * 2), // 2 days ago
                icon: "music.note"
            ),
            Hobby(
                name: "Running",
                category: .physical,
                description: "Training for a 10K race",
                startedDate: Date().addingTimeInterval(-60 * 60 * 24 * 120), // 120 days ago
                totalHoursSpent: 68.0,
                sessionsCount: 45,
                lastPracticed: Date().addingTimeInterval(-60 * 60 * 24), // Yesterday
                icon: "hare.fill"
            ),
            Hobby(
                name: "Photography",
                category: .creative,
                description: "Landscape and portrait photography",
                startedDate: Date().addingTimeInterval(-60 * 60 * 24 * 180), // 180 days ago
                totalHoursSpent: 92.5,
                sessionsCount: 28,
                lastPracticed: Date().addingTimeInterval(-60 * 60 * 24 * 5), // 5 days ago
                icon: "camera.fill"
            ),
            Hobby(
                name: "Cooking",
                category: .creative,
                description: "Exploring international cuisines",
                startedDate: Date().addingTimeInterval(-60 * 60 * 24 * 45), // 45 days ago
                totalHoursSpent: 34.0,
                sessionsCount: 22,
                lastPracticed: Date(),
                icon: "flame.fill"
            )
        ]
    }
    
    // MARK: - Sample Goals
    static func getSampleGoals() -> [PersonalGoal] {
        guard isDebug else { return [] }
        
        let calendar = Calendar.current
        
        return [
            PersonalGoal(
                title: "Learn Spanish",
                description: "Achieve conversational fluency in Spanish",
                category: .education,
                targetDate: calendar.date(byAdding: .month, value: 6, to: Date()),
                isCompleted: false,
                progress: 0.35,
                milestones: [
                    PersonalGoal.Milestone(title: "Complete beginner course", isCompleted: true),
                    PersonalGoal.Milestone(title: "Practice 30 days in a row", isCompleted: true),
                    PersonalGoal.Milestone(title: "Have first conversation", isCompleted: false),
                    PersonalGoal.Milestone(title: "Watch movie without subtitles", isCompleted: false)
                ]
            ),
            PersonalGoal(
                title: "Run a Half Marathon",
                description: "Complete a half marathon under 2 hours",
                category: .health,
                targetDate: calendar.date(byAdding: .month, value: 4, to: Date()),
                isCompleted: false,
                progress: 0.6,
                milestones: [
                    PersonalGoal.Milestone(title: "Run 5K without stopping", isCompleted: true),
                    PersonalGoal.Milestone(title: "Run 10K consistently", isCompleted: true),
                    PersonalGoal.Milestone(title: "Run 15K", isCompleted: true),
                    PersonalGoal.Milestone(title: "Complete half marathon", isCompleted: false)
                ]
            ),
            PersonalGoal(
                title: "Save for Emergency Fund",
                description: "Build 6 months of emergency savings",
                category: .financial,
                targetDate: calendar.date(byAdding: .year, value: 1, to: Date()),
                isCompleted: false,
                progress: 0.42,
                milestones: [
                    PersonalGoal.Milestone(title: "Save 1 month expenses", isCompleted: true),
                    PersonalGoal.Milestone(title: "Save 3 months expenses", isCompleted: false),
                    PersonalGoal.Milestone(title: "Save 6 months expenses", isCompleted: false)
                ]
            ),
            PersonalGoal(
                title: "Master SwiftUI",
                description: "Build 5 complete apps using SwiftUI",
                category: .career,
                targetDate: calendar.date(byAdding: .month, value: 8, to: Date()),
                isCompleted: false,
                progress: 0.4,
                milestones: [
                    PersonalGoal.Milestone(title: "Complete first app", isCompleted: true),
                    PersonalGoal.Milestone(title: "Complete second app", isCompleted: true),
                    PersonalGoal.Milestone(title: "Complete third app", isCompleted: false),
                    PersonalGoal.Milestone(title: "Complete fourth app", isCompleted: false),
                    PersonalGoal.Milestone(title: "Complete fifth app", isCompleted: false)
                ]
            ),
            PersonalGoal(
                title: "Read 24 Books This Year",
                description: "Read at least 2 books per month",
                category: .personal,
                targetDate: calendar.date(byAdding: .year, value: 1, to: Date()),
                isCompleted: false,
                progress: 0.29,
                milestones: [
                    PersonalGoal.Milestone(title: "Read 6 books", isCompleted: true),
                    PersonalGoal.Milestone(title: "Read 12 books", isCompleted: false),
                    PersonalGoal.Milestone(title: "Read 18 books", isCompleted: false),
                    PersonalGoal.Milestone(title: "Read 24 books", isCompleted: false)
                ]
            )
        ]
    }
    
    // MARK: - Load Seed Data
    static func loadSeedDataIfNeeded() {
        guard isDebug else { return }
        
        let dataService = DataSyncService.shared
        
        // Check if seed data already loaded
        let hasSeedData = UserDefaults.standard.bool(forKey: "hasSeedData")
        guard !hasSeedData else { return }
        
        // Load tasks if empty
        if let existingTasks = dataService.loadFromStorage(forKey: AppStorageKeys.dailyTasks, as: [PlannerTask].self),
           existingTasks.isEmpty {
            dataService.saveToStorage(getSampleTasks(), forKey: AppStorageKeys.dailyTasks)
        } else if dataService.loadFromStorage(forKey: AppStorageKeys.dailyTasks, as: [PlannerTask].self) == nil {
            dataService.saveToStorage(getSampleTasks(), forKey: AppStorageKeys.dailyTasks)
        }
        
        // Load hobbies if empty
        if let existingHobbies = dataService.loadFromStorage(forKey: AppStorageKeys.hobbies, as: [Hobby].self),
           existingHobbies.isEmpty {
            dataService.saveToStorage(getSampleHobbies(), forKey: AppStorageKeys.hobbies)
        } else if dataService.loadFromStorage(forKey: AppStorageKeys.hobbies, as: [Hobby].self) == nil {
            dataService.saveToStorage(getSampleHobbies(), forKey: AppStorageKeys.hobbies)
        }
        
        // Load goals if empty
        if let existingGoals = dataService.loadFromStorage(forKey: AppStorageKeys.personalGoals, as: [PersonalGoal].self),
           existingGoals.isEmpty {
            dataService.saveToStorage(getSampleGoals(), forKey: AppStorageKeys.personalGoals)
        } else if dataService.loadFromStorage(forKey: AppStorageKeys.personalGoals, as: [PersonalGoal].self) == nil {
            dataService.saveToStorage(getSampleGoals(), forKey: AppStorageKeys.personalGoals)
        }
        
        // Mark seed data as loaded
        UserDefaults.standard.set(true, forKey: "hasSeedData")
        
        print("✅ Seed data loaded for DEBUG build")
    }
}
