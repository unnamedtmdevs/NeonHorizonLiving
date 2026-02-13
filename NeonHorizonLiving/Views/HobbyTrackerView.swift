//
//  HobbyTrackerView.swift
//  NeonHorizonLiving
//
//  Hobby tracking view
//

import SwiftUI

struct HobbyTrackerView: View {
    @StateObject private var viewModel = HobbyTrackerViewModel()
    @State private var showingAddHobby = false
    @State private var selectedHobby: Hobby?
    
    var body: some View {
        ZStack {
            Theme.Colors.background
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                headerView
                
                ScrollView {
                    VStack(spacing: Theme.Spacing.lg) {
                        statsSection
                        hobbiesSection
                    }
                    .padding(Theme.Spacing.md)
                }
            }
        }
        .sheet(isPresented: $showingAddHobby) {
            AddHobbyView(viewModel: viewModel)
        }
        .sheet(item: $selectedHobby) { hobby in
            HobbyDetailView(hobby: hobby, viewModel: viewModel)
        }
    }
    
    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Hobby Tracker")
                    .font(.system(size: Theme.FontSize.largeTitle, weight: .bold))
                    .foregroundColor(Theme.Colors.textPrimary)
                
                Text("Track your passions")
                    .font(.system(size: Theme.FontSize.body))
                    .foregroundColor(Theme.Colors.textSecondary)
            }
            
            Spacer()
            
            Button(action: { showingAddHobby = true }) {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 32))
                    .foregroundColor(Theme.Colors.accent)
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background)
    }
    
    private var statsSection: some View {
        HStack(spacing: Theme.Spacing.md) {
            StatCard(
                title: "Total Hobbies",
                value: "\(viewModel.totalHobbies)",
                icon: "star.fill",
                color: Theme.Colors.accent
            )
            
            StatCard(
                title: "Hours Spent",
                value: String(format: "%.1f", viewModel.totalHoursSpent),
                icon: "clock.fill",
                color: Theme.Colors.accent
            )
        }
    }
    
    private var hobbiesSection: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
            if viewModel.hobbies.isEmpty {
                emptyStateView
            } else {
                ForEach(viewModel.hobbies) { hobby in
                    HobbyRowView(hobby: hobby)
                        .onTapGesture {
                            selectedHobby = hobby
                        }
                }
            }
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: Theme.Spacing.md) {
            Image(systemName: "paintbrush.pointed.fill")
                .font(.system(size: 60))
                .foregroundColor(Theme.Colors.textSecondary)
            
            Text("No hobbies yet")
                .font(.system(size: Theme.FontSize.title))
                .foregroundColor(Theme.Colors.textPrimary)
            
            Text("Tap the + button to track your first hobby")
                .font(.system(size: Theme.FontSize.body))
                .foregroundColor(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(Theme.Spacing.xl)
        .neonCard()
    }
}

struct HobbyRowView: View {
    let hobby: Hobby
    
    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            Image(systemName: hobby.icon)
                .font(.system(size: 32))
                .foregroundColor(Theme.Colors.accent)
                .frame(width: 50, height: 50)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(hobby.name)
                    .font(.system(size: Theme.FontSize.body, weight: .semibold))
                    .foregroundColor(Theme.Colors.textPrimary)
                
                Text(hobby.category.rawValue)
                    .font(.system(size: Theme.FontSize.caption))
                    .foregroundColor(Theme.Colors.textSecondary)
                
                HStack(spacing: Theme.Spacing.md) {
                    Label(String(format: "%.1fh", hobby.totalHoursSpent), systemImage: "clock")
                        .font(.system(size: Theme.FontSize.caption))
                        .foregroundColor(Theme.Colors.accent)
                    
                    Label("\(hobby.sessionsCount) sessions", systemImage: "chart.bar.fill")
                        .font(.system(size: Theme.FontSize.caption))
                        .foregroundColor(Theme.Colors.textSecondary)
                }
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

struct AddHobbyView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var viewModel: HobbyTrackerViewModel
    
    @State private var name = ""
    @State private var description = ""
    @State private var category: Hobby.Category = .other
    @State private var selectedIcon = "star.fill"
    
    let icons = ["star.fill", "paintbrush.fill", "book.fill", "music.note", "camera.fill", "gamecontroller.fill", "hammer.fill", "hare.fill", "flame.fill"]
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.Colors.background
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.Spacing.lg) {
                        NeonTextField("Hobby Name", text: $name, icon: "star.fill")
                        
                        NeonTextEditor("Description (optional)", text: $description)
                        
                        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                            Text("Category")
                                .font(.system(size: Theme.FontSize.body, weight: .semibold))
                                .foregroundColor(Theme.Colors.textPrimary)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: Theme.Spacing.sm) {
                                    ForEach(Hobby.Category.allCases, id: \.self) { cat in
                                        Button(action: { category = cat }) {
                                            VStack(spacing: 4) {
                                                Image(systemName: cat.iconName)
                                                Text(cat.rawValue)
                                                    .font(.system(size: Theme.FontSize.caption))
                                            }
                                            .foregroundColor(category == cat ? Theme.Colors.background : Theme.Colors.textPrimary)
                                            .padding(Theme.Spacing.sm)
                                            .background(category == cat ? Theme.Colors.accent : Theme.Colors.cardBackground)
                                            .cornerRadius(Theme.CornerRadius.sm)
                                        }
                                    }
                                }
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                            Text("Icon")
                                .font(.system(size: Theme.FontSize.body, weight: .semibold))
                                .foregroundColor(Theme.Colors.textPrimary)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: Theme.Spacing.sm) {
                                    ForEach(icons, id: \.self) { icon in
                                        Button(action: { selectedIcon = icon }) {
                                            Image(systemName: icon)
                                                .font(.system(size: 24))
                                                .foregroundColor(selectedIcon == icon ? Theme.Colors.background : Theme.Colors.accent)
                                                .frame(width: 50, height: 50)
                                                .background(selectedIcon == icon ? Theme.Colors.accent : Theme.Colors.cardBackground)
                                                .cornerRadius(Theme.CornerRadius.sm)
                                        }
                                    }
                                }
                            }
                        }
                        
                        NeonButton("Add Hobby", icon: "plus") {
                            let hobby = Hobby(
                                name: name,
                                category: category,
                                description: description,
                                icon: selectedIcon
                            )
                            viewModel.addHobby(hobby)
                            presentationMode.wrappedValue.dismiss()
                        }
                        .disabled(name.isEmpty)
                        .opacity(name.isEmpty ? 0.5 : 1.0)
                    }
                    .padding(Theme.Spacing.md)
                }
            }
            .navigationTitle("New Hobby")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct HobbyDetailView: View {
    @Environment(\.presentationMode) var presentationMode
    let hobby: Hobby
    @ObservedObject var viewModel: HobbyTrackerViewModel
    
    @State private var sessionDuration = 1.0
    @State private var sessionNotes = ""
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.Colors.background
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.Spacing.lg) {
                        VStack(spacing: Theme.Spacing.md) {
                            Image(systemName: hobby.icon)
                                .font(.system(size: 60))
                                .foregroundColor(Theme.Colors.accent)
                            
                            Text(hobby.name)
                                .font(.system(size: Theme.FontSize.largeTitle, weight: .bold))
                                .foregroundColor(Theme.Colors.textPrimary)
                            
                            Text(hobby.category.rawValue)
                                .font(.system(size: Theme.FontSize.body))
                                .foregroundColor(Theme.Colors.textSecondary)
                            
                            if !hobby.description.isEmpty {
                                Text(hobby.description)
                                    .font(.system(size: Theme.FontSize.body))
                                    .foregroundColor(Theme.Colors.textSecondary)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, Theme.Spacing.lg)
                            }
                        }
                        .padding(Theme.Spacing.lg)
                        .neonCard()
                        
                        HStack(spacing: Theme.Spacing.md) {
                            StatCard(
                                title: "Total Hours",
                                value: String(format: "%.1f", hobby.totalHoursSpent),
                                icon: "clock.fill",
                                color: Theme.Colors.accent
                            )
                            
                            StatCard(
                                title: "Sessions",
                                value: "\(hobby.sessionsCount)",
                                icon: "chart.bar.fill",
                                color: Theme.Colors.accent
                            )
                        }
                        
                        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                            Text("Log Session")
                                .font(.system(size: Theme.FontSize.title, weight: .bold))
                                .foregroundColor(Theme.Colors.textPrimary)
                            
                            VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                                Text("Duration: \(String(format: "%.1f", sessionDuration)) hours")
                                    .font(.system(size: Theme.FontSize.body))
                                    .foregroundColor(Theme.Colors.textPrimary)
                                
                                Slider(value: $sessionDuration, in: 0.5...12, step: 0.5)
                                    .accentColor(Theme.Colors.accent)
                            }
                            .padding(Theme.Spacing.md)
                            .background(Theme.Colors.cardBackground)
                            .cornerRadius(Theme.CornerRadius.md)
                            
                            NeonTextEditor("Session notes (optional)", text: $sessionNotes)
                            
                            NeonButton("Log Session", icon: "plus.circle.fill") {
                                viewModel.logSession(for: hobby, duration: sessionDuration, notes: sessionNotes)
                                presentationMode.wrappedValue.dismiss()
                            }
                        }
                        .padding(Theme.Spacing.md)
                        .neonCard()
                    }
                    .padding(Theme.Spacing.md)
                }
            }
            .navigationTitle("Hobby Details")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
