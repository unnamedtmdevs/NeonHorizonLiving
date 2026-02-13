//
//  DataSyncService.swift
//  NeonHorizonLiving
//
//  Service for data persistence - no cloud sync, no permissions
//

import Foundation
import Combine

class DataSyncService: ObservableObject {
    static let shared = DataSyncService()
    
    @Published var isSyncing = false
    @Published var lastSyncDate: Date?
    
    private init() {
        // Local storage only - no cloud permissions
    }
    
    // MARK: - Storage Helper Methods
    
    func saveToStorage<T: Codable>(_ data: T, forKey key: String) {
        if let encoded = try? JSONEncoder().encode(data) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    func loadFromStorage<T: Codable>(forKey key: String, as type: T.Type) -> T? {
        guard let data = UserDefaults.standard.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }
    
    func removeFromStorage(forKey key: String) {
        UserDefaults.standard.removeObject(forKey: key)
    }
    
    // MARK: - Sync Methods
    
    func syncData() {
        isSyncing = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            self?.isSyncing = false
            self?.lastSyncDate = Date()
        }
    }
    
    func resetAllData() {
        let keys = [
            AppStorageKeys.hasCompletedOnboarding,
            AppStorageKeys.userName,
            AppStorageKeys.userGoal,
            AppStorageKeys.dailyTasks,
            AppStorageKeys.hobbies,
            AppStorageKeys.personalGoals,
            AppStorageKeys.notificationsEnabled
        ]
        
        keys.forEach { UserDefaults.standard.removeObject(forKey: $0) }
        lastSyncDate = nil
    }
}
