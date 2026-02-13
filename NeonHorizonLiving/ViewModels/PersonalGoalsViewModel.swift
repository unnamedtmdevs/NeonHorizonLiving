//
//  PersonalGoalsViewModel.swift
//  NeonHorizonLiving
//
//  ViewModel for personal goals
//

import Foundation
import Combine
import SwiftUI

class PersonalGoalsViewModel: ObservableObject {
    @Published var goals: [PersonalGoal] = []
    @Published var showingAddGoal = false
    @Published var selectedGoal: PersonalGoal?
    
    private let dataService = DataSyncService.shared
    
    init() {
        loadGoals()
    }
    
    var activeGoals: [PersonalGoal] {
        goals.filter { !$0.isCompleted }
    }
    
    var completedGoals: [PersonalGoal] {
        goals.filter { $0.isCompleted }
    }
    
    var totalGoals: Int {
        goals.count
    }
    
    var averageProgress: Double {
        guard !activeGoals.isEmpty else { return 0 }
        let total = activeGoals.reduce(0.0) { $0 + $1.progress }
        return total / Double(activeGoals.count)
    }
    
    func addGoal(_ goal: PersonalGoal) {
        goals.append(goal)
        saveGoals()
    }
    
    func updateGoal(_ goal: PersonalGoal) {
        if let index = goals.firstIndex(where: { $0.id == goal.id }) {
            goals[index] = goal
            saveGoals()
        }
    }
    
    func deleteGoal(_ goal: PersonalGoal) {
        goals.removeAll { $0.id == goal.id }
        saveGoals()
    }
    
    func toggleGoalCompletion(_ goal: PersonalGoal) {
        if let index = goals.firstIndex(where: { $0.id == goal.id }) {
            goals[index].isCompleted.toggle()
            if goals[index].isCompleted {
                goals[index].progress = 1.0
            }
            saveGoals()
        }
    }
    
    func updateProgress(for goal: PersonalGoal, progress: Double) {
        if let index = goals.firstIndex(where: { $0.id == goal.id }) {
            goals[index].progress = min(max(progress, 0), 1.0)
            saveGoals()
        }
    }
    
    func toggleMilestone(goalId: UUID, milestoneId: UUID) {
        if let goalIndex = goals.firstIndex(where: { $0.id == goalId }),
           let milestoneIndex = goals[goalIndex].milestones.firstIndex(where: { $0.id == milestoneId }) {
            goals[goalIndex].milestones[milestoneIndex].isCompleted.toggle()
            
            if goals[goalIndex].milestones[milestoneIndex].isCompleted {
                goals[goalIndex].milestones[milestoneIndex].completedDate = Date()
            } else {
                goals[goalIndex].milestones[milestoneIndex].completedDate = nil
            }
            
            let completedCount = goals[goalIndex].milestones.filter { $0.isCompleted }.count
            let totalCount = goals[goalIndex].milestones.count
            goals[goalIndex].progress = totalCount > 0 ? Double(completedCount) / Double(totalCount) : 0
            
            saveGoals()
        }
    }
    
    private func loadGoals() {
        if let loaded = dataService.loadFromStorage(forKey: AppStorageKeys.personalGoals, as: [PersonalGoal].self) {
            goals = loaded
        }
    }
    
    private func saveGoals() {
        dataService.saveToStorage(goals, forKey: AppStorageKeys.personalGoals)
    }
}
