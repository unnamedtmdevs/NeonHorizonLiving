//
//  ContentView.swift
//  NeonHorizonLiving
//
//  Main content view with tab navigation
//

import SwiftUI

struct ContentView: View {
    @AppStorage(AppStorageKeys.hasCompletedOnboarding) private var hasCompletedOnboarding = false
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack {
            if hasCompletedOnboarding {
                mainTabView
            } else {
                OnboardingView(hasCompletedOnboarding: $hasCompletedOnboarding)
            }
        }
    }
    
    private var mainTabView: some View {
        TabView(selection: $selectedTab) {
            DailyPlannerView()
                .tabItem {
                    Label("Planner", systemImage: "calendar")
                }
                .tag(0)
            
            HobbyTrackerView()
                .tabItem {
                    Label("Hobbies", systemImage: "star.fill")
                }
                .tag(1)
            
            PersonalGoalsView()
                .tabItem {
                    Label("Goals", systemImage: "flag.fill")
                }
                .tag(2)
            
            InspirationFeedView()
                .tabItem {
                    Label("Inspire", systemImage: "lightbulb.fill")
                }
                .tag(3)
            
            SettingsView(hasCompletedOnboarding: $hasCompletedOnboarding)
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
                .tag(4)
        }
        .accentColor(Theme.Colors.accent)
    }
}

#Preview {
    ContentView()
}
