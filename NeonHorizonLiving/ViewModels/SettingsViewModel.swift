//
//  SettingsViewModel.swift
//  NeonHorizonLiving
//
//  ViewModel for settings
//

import Foundation
import Combine
import SwiftUI

class SettingsViewModel: ObservableObject {
    @Published var notificationsEnabled = UserDefaults.standard.bool(forKey: AppStorageKeys.notificationsEnabled)
    @Published var showingDeleteConfirmation = false
    
    private let dataService = DataSyncService.shared
    private let notificationService = NotificationService.shared
    
    var userName: String {
        UserDefaults.standard.string(forKey: AppStorageKeys.userName) ?? "User"
    }
    
    var userGoal: String {
        UserDefaults.standard.string(forKey: AppStorageKeys.userGoal) ?? "No goal set"
    }
    
    var isDebugMode: Bool {
        #if DEBUG
        return true
        #else
        return false
        #endif
    }
    
    func toggleNotifications() {
        notificationsEnabled.toggle()
        UserDefaults.standard.set(notificationsEnabled, forKey: AppStorageKeys.notificationsEnabled)
        // Notifications disabled - no permissions requested
    }
    
    func deleteAccount() {
        dataService.resetAllData()
    }
    
    func syncData() {
        dataService.syncData()
    }
    
    func reloadSeedData() {
        // Clear existing data
        dataService.resetAllData()
        
        // Reset seed data flag
        UserDefaults.standard.set(false, forKey: "hasSeedData")
        
        // Load fresh seed data
        SeedData.loadSeedDataIfNeeded()
    }
}
