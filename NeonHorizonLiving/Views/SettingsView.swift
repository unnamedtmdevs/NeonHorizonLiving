//
//  SettingsView.swift
//  NeonHorizonLiving
//
//  Settings view
//

import SwiftUI

struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    @State private var showingDeleteAlert = false
    @Binding var hasCompletedOnboarding: Bool
    
    var body: some View {
        ZStack {
            Theme.Colors.background
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                headerView
                
                ScrollView {
                    VStack(spacing: Theme.Spacing.lg) {
                        profileSection
                        dataSection
                        aboutSection
                    }
                    .padding(Theme.Spacing.md)
                }
            }
        }
        .alert(isPresented: $showingDeleteAlert) {
            Alert(
                title: Text("Delete Account"),
                message: Text("This will permanently delete all your data. This action cannot be undone."),
                primaryButton: .destructive(Text("Delete")) {
                    viewModel.deleteAccount()
                    hasCompletedOnboarding = false
                },
                secondaryButton: .cancel()
            )
        }
    }
    
    private var headerView: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Settings")
                .font(.system(size: Theme.FontSize.largeTitle, weight: .bold))
                .foregroundColor(Theme.Colors.textPrimary)
            
            Text("Manage your preferences")
                .font(.system(size: Theme.FontSize.body))
                .foregroundColor(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background)
    }
    
    private var profileSection: some View {
        VStack(spacing: Theme.Spacing.md) {
            HStack(spacing: Theme.Spacing.md) {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 60))
                    .foregroundColor(Theme.Colors.accent)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(viewModel.userName)
                        .font(.system(size: Theme.FontSize.title, weight: .bold))
                        .foregroundColor(Theme.Colors.textPrimary)
                    
                    Text(viewModel.userGoal)
                        .font(.system(size: Theme.FontSize.body))
                        .foregroundColor(Theme.Colors.textSecondary)
                }
                
                Spacer()
            }
        }
        .padding(Theme.Spacing.md)
        .neonCard()
    }
    
    private var dataSection: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
            Text("Data")
                .font(.system(size: Theme.FontSize.title, weight: .bold))
                .foregroundColor(Theme.Colors.textPrimary)
            
            Button(action: {
                viewModel.syncData()
            }) {
                HStack {
                    Image(systemName: "arrow.triangle.2.circlepath")
                        .foregroundColor(Theme.Colors.accent)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Refresh Data")
                            .font(.system(size: Theme.FontSize.body))
                            .foregroundColor(Theme.Colors.textPrimary)
                        
                        Text("Reload your local data")
                            .font(.system(size: Theme.FontSize.caption))
                            .foregroundColor(Theme.Colors.textSecondary)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(Theme.Colors.textSecondary)
                }
                .padding(Theme.Spacing.md)
                .background(Theme.Colors.cardBackground)
                .cornerRadius(Theme.CornerRadius.md)
            }
            
            // DEBUG: Reload seed data
            if viewModel.isDebugMode {
                Button(action: {
                    viewModel.reloadSeedData()
                }) {
                    HStack {
                        Image(systemName: "wand.and.stars")
                            .foregroundColor(.orange)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Reload Seed Data")
                                .font(.system(size: Theme.FontSize.body))
                                .foregroundColor(.orange)
                            
                            Text("DEBUG: Load sample data")
                                .font(.system(size: Theme.FontSize.caption))
                                .foregroundColor(Theme.Colors.textSecondary)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .foregroundColor(Theme.Colors.textSecondary)
                    }
                    .padding(Theme.Spacing.md)
                    .background(Theme.Colors.cardBackground)
                    .cornerRadius(Theme.CornerRadius.md)
                }
            }
            
            Button(action: {
                showingDeleteAlert = true
            }) {
                HStack {
                    Image(systemName: "trash.fill")
                        .foregroundColor(.red)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Delete Account")
                            .font(.system(size: Theme.FontSize.body))
                            .foregroundColor(.red)
                        
                        Text("Permanently delete all your data")
                            .font(.system(size: Theme.FontSize.caption))
                            .foregroundColor(Theme.Colors.textSecondary)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(Theme.Colors.textSecondary)
                }
                .padding(Theme.Spacing.md)
                .background(Theme.Colors.cardBackground)
                .cornerRadius(Theme.CornerRadius.md)
            }
        }
        .padding(Theme.Spacing.md)
        .neonCard()
    }
    
    private var aboutSection: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
            Text("About")
                .font(.system(size: Theme.FontSize.title, weight: .bold))
                .foregroundColor(Theme.Colors.textPrimary)
            
            VStack(spacing: Theme.Spacing.sm) {
                infoRow(title: "Version", value: "1.0.0")
                infoRow(title: "Build", value: "100")
            }
            
            Text("Neon Horizon Living")
                .font(.system(size: Theme.FontSize.body, weight: .semibold))
                .foregroundColor(Theme.Colors.textPrimary)
                .frame(maxWidth: .infinity)
                .padding(.top, Theme.Spacing.sm)
            
            Text("Your personal companion for daily planning, hobby tracking, and self-improvement")
                .font(.system(size: Theme.FontSize.caption))
                .foregroundColor(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
        }
        .padding(Theme.Spacing.md)
        .neonCard()
    }
    
    private func infoRow(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .font(.system(size: Theme.FontSize.body))
                .foregroundColor(Theme.Colors.textSecondary)
            
            Spacer()
            
            Text(value)
                .font(.system(size: Theme.FontSize.body))
                .foregroundColor(Theme.Colors.textPrimary)
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.cardBackground)
        .cornerRadius(Theme.CornerRadius.md)
    }
}
