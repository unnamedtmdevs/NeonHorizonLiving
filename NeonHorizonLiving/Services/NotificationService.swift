//
//  NotificationService.swift
//  NeonHorizonLiving
//
//  Service stub - no permissions requested
//

import Foundation
import Combine

class NotificationService: ObservableObject {
    static let shared = NotificationService()
    
    @Published var isAuthorized = false
    
    private init() {
        // No authorization checks
    }
    
    func requestAuthorization() {
        // No permissions requested
    }
    
    func checkAuthorizationStatus() {
        // No permissions requested
    }
    
    func scheduleTaskReminder(for task: PlannerTask) {
        // Notifications disabled - no permissions requested
    }
    
    func cancelNotification(withId id: UUID) {
        // Notifications disabled - no permissions requested
    }
    
    func scheduleDailyMotivation() {
        // Notifications disabled - no permissions requested
    }
    
    func cancelDailyMotivation() {
        // Notifications disabled - no permissions requested
    }
}
