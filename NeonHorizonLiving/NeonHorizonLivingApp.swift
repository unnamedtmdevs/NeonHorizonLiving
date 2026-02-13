//
//  NeonHorizonLivingApp.swift
//  NeonHorizonLiving
//
//  Created by Simon Bakhanets on 14.02.2026.
//

import SwiftUI
import UIKit

@main
struct NeonHorizonLivingApp: App {
    
    init() {
        // Fix TextEditor white background globally (iOS 15.6 compatible)
        UITextView.appearance().backgroundColor = .clear
        
        // Load seed data for DEBUG builds
        #if DEBUG
        SeedData.loadSeedDataIfNeeded()
        #endif
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
