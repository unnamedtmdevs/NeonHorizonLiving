//
//  OnboardingView.swift
//  NeonHorizonLiving
//
//  Onboarding flow view
//

import SwiftUI

struct OnboardingView: View {
    @StateObject private var viewModel = OnboardingViewModel()
    @Binding var hasCompletedOnboarding: Bool
    
    var body: some View {
        ZStack {
            Theme.Colors.background
                .ignoresSafeArea()
            
            VStack(spacing: Theme.Spacing.xl) {
                if viewModel.currentStep < viewModel.steps.count {
                    onboardingStepView
                } else {
                    personalizeView
                }
                
                Spacer()
                
                navigationButtons
            }
            .padding(Theme.Spacing.lg)
        }
    }
    
    private var onboardingStepView: some View {
        VStack(spacing: Theme.Spacing.xl) {
            Spacer()
            
            Image(systemName: viewModel.steps[viewModel.currentStep].icon)
                .font(.system(size: 80))
                .foregroundColor(Theme.Colors.accent)
            
            VStack(spacing: Theme.Spacing.md) {
                Text(viewModel.steps[viewModel.currentStep].title)
                    .font(.system(size: Theme.FontSize.largeTitle, weight: .bold))
                    .foregroundColor(Theme.Colors.textPrimary)
                    .multilineTextAlignment(.center)
                
                Text(viewModel.steps[viewModel.currentStep].description)
                    .font(.system(size: Theme.FontSize.body))
                    .foregroundColor(Theme.Colors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, Theme.Spacing.lg)
            }
            
            Spacer()
            
            HStack(spacing: Theme.Spacing.xs) {
                ForEach(0..<viewModel.steps.count, id: \.self) { index in
                    Circle()
                        .fill(index == viewModel.currentStep ? Theme.Colors.accent : Theme.Colors.textSecondary)
                        .frame(width: 8, height: 8)
                }
            }
        }
    }
    
    private var personalizeView: some View {
        VStack(spacing: Theme.Spacing.lg) {
            Spacer()
            
            Image(systemName: "person.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(Theme.Colors.accent)
            
            Text("Let's Personalize")
                .font(.system(size: Theme.FontSize.largeTitle, weight: .bold))
                .foregroundColor(Theme.Colors.textPrimary)
            
            VStack(spacing: Theme.Spacing.md) {
                NeonTextField("Your Name", text: $viewModel.userName, icon: "person.fill")
                
                VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                    Text("What's your main goal?")
                        .font(.system(size: Theme.FontSize.body))
                        .foregroundColor(Theme.Colors.textSecondary)
                    
                    ForEach(viewModel.goalOptions, id: \.self) { goal in
                        Button(action: {
                            viewModel.selectedGoal = goal
                        }) {
                            HStack {
                                Image(systemName: viewModel.selectedGoal == goal ? "checkmark.circle.fill" : "circle")
                                    .foregroundColor(Theme.Colors.accent)
                                Text(goal)
                                    .foregroundColor(Theme.Colors.textPrimary)
                                Spacer()
                            }
                            .padding(Theme.Spacing.sm)
                            .background(Theme.Colors.cardBackground)
                            .cornerRadius(Theme.CornerRadius.sm)
                        }
                    }
                }
            }
            .padding(.horizontal, Theme.Spacing.md)
            
            Spacer()
        }
    }
    
    private var navigationButtons: some View {
        HStack(spacing: Theme.Spacing.md) {
            if viewModel.currentStep > 0 {
                NeonSecondaryButton("Back", icon: "arrow.left") {
                    viewModel.previousStep()
                }
            }
            
            Spacer()
            
            if viewModel.currentStep < viewModel.steps.count {
                NeonButton("Next", icon: "arrow.right") {
                    viewModel.nextStep()
                }
            } else {
                NeonButton("Get Started", icon: "arrow.right") {
                    if !viewModel.userName.isEmpty && !viewModel.selectedGoal.isEmpty {
                        viewModel.completeOnboarding()
                        hasCompletedOnboarding = true
                    }
                }
                .opacity(viewModel.userName.isEmpty || viewModel.selectedGoal.isEmpty ? 0.5 : 1.0)
                .disabled(viewModel.userName.isEmpty || viewModel.selectedGoal.isEmpty)
            }
        }
    }
}
