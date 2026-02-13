//
//  OnboardingViewModel.swift
//  NeonHorizonLiving
//
//  ViewModel for onboarding flow
//

import Foundation
import Combine
import SwiftUI

class OnboardingViewModel: ObservableObject {
    @Published var currentStep = 0
    @Published var userName = ""
    @Published var selectedGoal = ""
    
    let steps = [
        OnboardingStep(
            title: "Welcome to Neon Horizon Living",
            description: "Your personal companion for daily planning, hobby tracking, and self-improvement",
            icon: "sparkles"
        ),
        OnboardingStep(
            title: "Plan Your Day",
            description: "Create customizable schedules, set reminders, and manage tasks effortlessly",
            icon: "calendar"
        ),
        OnboardingStep(
            title: "Track Your Hobbies",
            description: "Log your passions, monitor progress, and discover new interests",
            icon: "paintbrush.pointed.fill"
        ),
        OnboardingStep(
            title: "Achieve Your Goals",
            description: "Set personal milestones and track your journey to success",
            icon: "flag.fill"
        ),
        OnboardingStep(
            title: "Get Inspired Daily",
            description: "Access curated motivational content to fuel your growth",
            icon: "lightbulb.fill"
        )
    ]
    
    let goalOptions = [
        "Improve productivity",
        "Build better habits",
        "Pursue hobbies",
        "Achieve personal goals",
        "Stay motivated"
    ]
    
    func nextStep() {
        if currentStep < steps.count {
            currentStep += 1
        }
    }
    
    func previousStep() {
        if currentStep > 0 {
            currentStep -= 1
        }
    }
    
    func completeOnboarding() {
        UserDefaults.standard.set(true, forKey: AppStorageKeys.hasCompletedOnboarding)
        UserDefaults.standard.set(userName, forKey: AppStorageKeys.userName)
        UserDefaults.standard.set(selectedGoal, forKey: AppStorageKeys.userGoal)
    }
}

struct OnboardingStep {
    let title: String
    let description: String
    let icon: String
}
