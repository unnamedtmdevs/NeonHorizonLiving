//
//  DailyPlannerViewModel.swift
//  NeonHorizonLiving
//
//  ViewModel for daily planner
//

import Foundation
import Combine
import SwiftUI

class DailyPlannerViewModel: ObservableObject {
    @Published var tasks: [PlannerTask] = []
    @Published var selectedDate = Date()
    @Published var showingAddTask = false
    
    private let dataService = DataSyncService.shared
    private let notificationService = NotificationService.shared
    
    init() {
        loadTasks()
    }
    
    var todayTasks: [PlannerTask] {
        tasks.filter { task in
            Calendar.current.isDate(task.createdDate, inSameDayAs: selectedDate)
        }
    }
    
    var completedTasksCount: Int {
        todayTasks.filter { $0.isCompleted }.count
    }
    
    var totalTasksCount: Int {
        todayTasks.count
    }
    
    var completionPercentage: Double {
        guard totalTasksCount > 0 else { return 0 }
        return Double(completedTasksCount) / Double(totalTasksCount)
    }
    
    func addTask(_ task: PlannerTask) {
        tasks.append(task)
        saveTasks()
        // Notifications disabled - no permissions requested
    }
    
    func updateTask(_ task: PlannerTask) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index] = task
            saveTasks()
        }
    }
    
    func deleteTask(_ task: PlannerTask) {
        tasks.removeAll { $0.id == task.id }
        saveTasks()
    }
    
    func toggleTaskCompletion(_ task: PlannerTask) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index].isCompleted.toggle()
            saveTasks()
        }
    }
    
    private func loadTasks() {
        if let loaded = dataService.loadFromStorage(forKey: AppStorageKeys.dailyTasks, as: [PlannerTask].self) {
            tasks = loaded
        }
    }
    
    private func saveTasks() {
        dataService.saveToStorage(tasks, forKey: AppStorageKeys.dailyTasks)
    }
}
