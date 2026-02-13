//
//  PersonalGoalsView.swift
//  NeonHorizonLiving
//
//  Personal goals view
//

import SwiftUI

struct PersonalGoalsView: View {
    @StateObject private var viewModel = PersonalGoalsViewModel()
    @State private var showingAddGoal = false
    @State private var selectedGoal: PersonalGoal?
    
    var body: some View {
        ZStack {
            Theme.Colors.background
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                headerView
                
                ScrollView {
                    VStack(spacing: Theme.Spacing.lg) {
                        statsSection
                        goalsSection
                    }
                    .padding(Theme.Spacing.md)
                }
            }
        }
        .sheet(isPresented: $showingAddGoal) {
            AddGoalView(viewModel: viewModel)
        }
        .sheet(item: $selectedGoal) { goal in
            GoalDetailView(goal: goal, viewModel: viewModel)
        }
    }
    
    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Personal Goals")
                    .font(.system(size: Theme.FontSize.largeTitle, weight: .bold))
                    .foregroundColor(Theme.Colors.textPrimary)
                
                Text("Achieve your dreams")
                    .font(.system(size: Theme.FontSize.body))
                    .foregroundColor(Theme.Colors.textSecondary)
            }
            
            Spacer()
            
            Button(action: { showingAddGoal = true }) {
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
                title: "Active Goals",
                value: "\(viewModel.activeGoals.count)",
                icon: "target",
                color: Theme.Colors.accent
            )
            
            StatCard(
                title: "Avg Progress",
                value: "\(Int(viewModel.averageProgress * 100))%",
                icon: "chart.line.uptrend.xyaxis",
                color: Theme.Colors.accent
            )
        }
    }
    
    private var goalsSection: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
            if !viewModel.activeGoals.isEmpty {
                Text("Active Goals")
                    .font(.system(size: Theme.FontSize.title, weight: .bold))
                    .foregroundColor(Theme.Colors.textPrimary)
                
                ForEach(viewModel.activeGoals) { goal in
                    GoalRowView(goal: goal, viewModel: viewModel)
                        .onTapGesture {
                            selectedGoal = goal
                        }
                }
            }
            
            if !viewModel.completedGoals.isEmpty {
                Text("Completed Goals")
                    .font(.system(size: Theme.FontSize.title, weight: .bold))
                    .foregroundColor(Theme.Colors.textPrimary)
                    .padding(.top, Theme.Spacing.md)
                
                ForEach(viewModel.completedGoals) { goal in
                    GoalRowView(goal: goal, viewModel: viewModel)
                        .onTapGesture {
                            selectedGoal = goal
                        }
                }
            }
            
            if viewModel.goals.isEmpty {
                emptyStateView
            }
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: Theme.Spacing.md) {
            Image(systemName: "flag.fill")
                .font(.system(size: 60))
                .foregroundColor(Theme.Colors.textSecondary)
            
            Text("No goals yet")
                .font(.system(size: Theme.FontSize.title))
                .foregroundColor(Theme.Colors.textPrimary)
            
            Text("Tap the + button to set your first goal")
                .font(.system(size: Theme.FontSize.body))
                .foregroundColor(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(Theme.Spacing.xl)
        .neonCard()
    }
}

struct GoalRowView: View {
    let goal: PersonalGoal
    @ObservedObject var viewModel: PersonalGoalsViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
            HStack {
                Image(systemName: goal.category.iconName)
                    .foregroundColor(Theme.Colors.accent)
                
                Text(goal.title)
                    .font(.system(size: Theme.FontSize.body, weight: .semibold))
                    .foregroundColor(Theme.Colors.textPrimary)
                
                Spacer()
                
                if goal.isCompleted {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                }
            }
            
            if !goal.description.isEmpty {
                Text(goal.description)
                    .font(.system(size: Theme.FontSize.caption))
                    .foregroundColor(Theme.Colors.textSecondary)
                    .lineLimit(2)
            }
            
            HStack {
                Text("\(Int(goal.progress * 100))% complete")
                    .font(.system(size: Theme.FontSize.caption))
                    .foregroundColor(Theme.Colors.accent)
                
                Spacer()
                
                if let targetDate = goal.targetDate {
                    Text(targetDate.formatted())
                        .font(.system(size: Theme.FontSize.caption))
                        .foregroundColor(Theme.Colors.textSecondary)
                }
            }
            
            ProgressBar(progress: goal.progress, height: 6)
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.cardBackground)
        .cornerRadius(Theme.CornerRadius.md)
    }
}

struct AddGoalView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var viewModel: PersonalGoalsViewModel
    
    @State private var title = ""
    @State private var description = ""
    @State private var category: PersonalGoal.Category = .personal
    @State private var hasTargetDate = false
    @State private var targetDate = Date()
    @State private var milestones: [String] = [""]
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.Colors.background
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.Spacing.lg) {
                        NeonTextField("Goal Title", text: $title, icon: "flag.fill")
                        
                        NeonTextEditor("Description (optional)", text: $description)
                        
                        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                            Text("Category")
                                .font(.system(size: Theme.FontSize.body, weight: .semibold))
                                .foregroundColor(Theme.Colors.textPrimary)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: Theme.Spacing.sm) {
                                    ForEach(PersonalGoal.Category.allCases, id: \.self) { cat in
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
                        
                        Toggle(isOn: $hasTargetDate) {
                            Text("Set Target Date")
                                .font(.system(size: Theme.FontSize.body))
                                .foregroundColor(Theme.Colors.textPrimary)
                        }
                        .padding(Theme.Spacing.md)
                        .background(Theme.Colors.cardBackground)
                        .cornerRadius(Theme.CornerRadius.md)
                        
                        if hasTargetDate {
                            DatePicker("Target Date", selection: $targetDate, displayedComponents: [.date])
                                .datePickerStyle(GraphicalDatePickerStyle())
                                .padding(Theme.Spacing.md)
                                .background(Theme.Colors.cardBackground)
                                .cornerRadius(Theme.CornerRadius.md)
                        }
                        
                        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                            HStack {
                                Text("Milestones (optional)")
                                    .font(.system(size: Theme.FontSize.body, weight: .semibold))
                                    .foregroundColor(Theme.Colors.textPrimary)
                                
                                Spacer()
                                
                                Button(action: {
                                    milestones.append("")
                                }) {
                                    Image(systemName: "plus.circle.fill")
                                        .foregroundColor(Theme.Colors.accent)
                                }
                            }
                            
                            ForEach(milestones.indices, id: \.self) { index in
                                HStack {
                                    NeonTextField("Milestone \(index + 1)", text: $milestones[index])
                                    
                                    if milestones.count > 1 {
                                        Button(action: {
                                            milestones.remove(at: index)
                                        }) {
                                            Image(systemName: "minus.circle.fill")
                                                .foregroundColor(.red)
                                        }
                                    }
                                }
                            }
                        }
                        
                        NeonButton("Add Goal", icon: "plus") {
                            let goalMilestones = milestones
                                .filter { !$0.isEmpty }
                                .map { PersonalGoal.Milestone(title: $0) }
                            
                            let goal = PersonalGoal(
                                title: title,
                                description: description,
                                category: category,
                                targetDate: hasTargetDate ? targetDate : nil,
                                milestones: goalMilestones
                            )
                            viewModel.addGoal(goal)
                            presentationMode.wrappedValue.dismiss()
                        }
                        .disabled(title.isEmpty)
                        .opacity(title.isEmpty ? 0.5 : 1.0)
                    }
                    .padding(Theme.Spacing.md)
                }
            }
            .navigationTitle("New Goal")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct GoalDetailView: View {
    @Environment(\.presentationMode) var presentationMode
    let goal: PersonalGoal
    @ObservedObject var viewModel: PersonalGoalsViewModel
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.Colors.background
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.Spacing.lg) {
                        VStack(spacing: Theme.Spacing.md) {
                            Image(systemName: goal.category.iconName)
                                .font(.system(size: 60))
                                .foregroundColor(Theme.Colors.accent)
                            
                            Text(goal.title)
                                .font(.system(size: Theme.FontSize.largeTitle, weight: .bold))
                                .foregroundColor(Theme.Colors.textPrimary)
                                .multilineTextAlignment(.center)
                            
                            Text(goal.category.rawValue)
                                .font(.system(size: Theme.FontSize.body))
                                .foregroundColor(Theme.Colors.textSecondary)
                            
                            if !goal.description.isEmpty {
                                Text(goal.description)
                                    .font(.system(size: Theme.FontSize.body))
                                    .foregroundColor(Theme.Colors.textSecondary)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, Theme.Spacing.lg)
                            }
                            
                            VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                                HStack {
                                    Text("Progress")
                                        .font(.system(size: Theme.FontSize.body, weight: .semibold))
                                        .foregroundColor(Theme.Colors.textPrimary)
                                    Spacer()
                                    Text("\(Int(goal.progress * 100))%")
                                        .font(.system(size: Theme.FontSize.body, weight: .bold))
                                        .foregroundColor(Theme.Colors.accent)
                                }
                                ProgressBar(progress: goal.progress)
                            }
                            .padding(.top, Theme.Spacing.sm)
                        }
                        .padding(Theme.Spacing.lg)
                        .neonCard()
                        
                        if !goal.milestones.isEmpty {
                            VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                                Text("Milestones")
                                    .font(.system(size: Theme.FontSize.title, weight: .bold))
                                    .foregroundColor(Theme.Colors.textPrimary)
                                
                                ForEach(goal.milestones) { milestone in
                                    Button(action: {
                                        viewModel.toggleMilestone(goalId: goal.id, milestoneId: milestone.id)
                                    }) {
                                        HStack(spacing: Theme.Spacing.md) {
                                            Image(systemName: milestone.isCompleted ? "checkmark.circle.fill" : "circle")
                                                .font(.system(size: 24))
                                                .foregroundColor(milestone.isCompleted ? .green : Theme.Colors.textSecondary)
                                            
                                            Text(milestone.title)
                                                .font(.system(size: Theme.FontSize.body))
                                                .foregroundColor(Theme.Colors.textPrimary)
                                                .strikethrough(milestone.isCompleted)
                                            
                                            Spacer()
                                        }
                                        .padding(Theme.Spacing.md)
                                        .background(Theme.Colors.cardBackground)
                                        .cornerRadius(Theme.CornerRadius.md)
                                    }
                                }
                            }
                            .padding(Theme.Spacing.md)
                            .neonCard()
                        }
                        
                        if !goal.isCompleted {
                            NeonButton("Mark as Complete", icon: "checkmark.circle.fill") {
                                viewModel.toggleGoalCompletion(goal)
                                presentationMode.wrappedValue.dismiss()
                            }
                        }
                    }
                    .padding(Theme.Spacing.md)
                }
            }
            .navigationTitle("Goal Details")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
