//
//  HobbyTrackerViewModel.swift
//  NeonHorizonLiving
//
//  ViewModel for hobby tracking
//

import Foundation
import Combine
import SwiftUI

class HobbyTrackerViewModel: ObservableObject {
    @Published var hobbies: [Hobby] = []
    @Published var showingAddHobby = false
    @Published var selectedHobby: Hobby?
    
    private let dataService = DataSyncService.shared
    
    init() {
        loadHobbies()
    }
    
    var totalHobbies: Int {
        hobbies.count
    }
    
    var totalHoursSpent: Double {
        hobbies.reduce(0) { $0 + $1.totalHoursSpent }
    }
    
    var mostPracticedHobby: Hobby? {
        hobbies.max(by: { $0.totalHoursSpent < $1.totalHoursSpent })
    }
    
    func addHobby(_ hobby: Hobby) {
        hobbies.append(hobby)
        saveHobbies()
    }
    
    func updateHobby(_ hobby: Hobby) {
        if let index = hobbies.firstIndex(where: { $0.id == hobby.id }) {
            hobbies[index] = hobby
            saveHobbies()
        }
    }
    
    func deleteHobby(_ hobby: Hobby) {
        hobbies.removeAll { $0.id == hobby.id }
        saveHobbies()
    }
    
    func logSession(for hobby: Hobby, duration: Double, notes: String = "") {
        if let index = hobbies.firstIndex(where: { $0.id == hobby.id }) {
            hobbies[index].totalHoursSpent += duration
            hobbies[index].sessionsCount += 1
            hobbies[index].lastPracticed = Date()
            saveHobbies()
        }
    }
    
    private func loadHobbies() {
        if let loaded = dataService.loadFromStorage(forKey: AppStorageKeys.hobbies, as: [Hobby].self) {
            hobbies = loaded
        }
    }
    
    private func saveHobbies() {
        dataService.saveToStorage(hobbies, forKey: AppStorageKeys.hobbies)
    }
}
