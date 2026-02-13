//
//  DailyPlannerView.swift
//  NeonHorizonLiving
//
//  Daily planner view
//

import SwiftUI

struct DailyPlannerView: View {
    @StateObject private var viewModel = DailyPlannerViewModel()
    @State private var showingAddTask = false
    
    var body: some View {
        ZStack {
            Theme.Colors.background
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                headerView
                
                ScrollView {
                    VStack(spacing: Theme.Spacing.lg) {
                        statsSection
                        tasksSection
                    }
                    .padding(Theme.Spacing.md)
                }
            }
        }
        .sheet(isPresented: $showingAddTask) {
            AddTaskView(viewModel: viewModel)
        }
    }
    
    private var headerView: some View {
        VStack(spacing: Theme.Spacing.sm) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Daily Planner")
                        .font(.system(size: Theme.FontSize.largeTitle, weight: .bold))
                        .foregroundColor(Theme.Colors.textPrimary)
                    
                    Text(Date().formatted())
                        .font(.system(size: Theme.FontSize.body))
                        .foregroundColor(Theme.Colors.textSecondary)
                }
                
                Spacer()
                
                Button(action: { showingAddTask = true }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 32))
                        .foregroundColor(Theme.Colors.accent)
                }
            }
            .padding(Theme.Spacing.md)
        }
        .background(Theme.Colors.background)
    }
    
    private var statsSection: some View {
        HStack(spacing: Theme.Spacing.md) {
            StatCard(
                title: "Total Tasks",
                value: "\(viewModel.totalTasksCount)",
                icon: "list.bullet",
                color: Theme.Colors.accent
            )
            
            StatCard(
                title: "Completed",
                value: "\(viewModel.completedTasksCount)",
                icon: "checkmark.circle.fill",
                color: Theme.Colors.accent
            )
        }
    }
    
    private var tasksSection: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
            if viewModel.todayTasks.isEmpty {
                emptyStateView
            } else {
                VStack(spacing: Theme.Spacing.sm) {
                    if viewModel.totalTasksCount > 0 {
                        progressView
                    }
                    
                    ForEach(viewModel.todayTasks) { task in
                        TaskRowView(task: task, viewModel: viewModel)
                    }
                }
            }
        }
    }
    
    private var progressView: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
            HStack {
                Text("Progress")
                    .font(.system(size: Theme.FontSize.body, weight: .semibold))
                    .foregroundColor(Theme.Colors.textPrimary)
                Spacer()
                Text("\(Int(viewModel.completionPercentage * 100))%")
                    .font(.system(size: Theme.FontSize.body, weight: .bold))
                    .foregroundColor(Theme.Colors.accent)
            }
            ProgressBar(progress: viewModel.completionPercentage)
        }
        .neonCard()
    }
    
    private var emptyStateView: some View {
        VStack(spacing: Theme.Spacing.md) {
            Image(systemName: "calendar")
                .font(.system(size: 60))
                .foregroundColor(Theme.Colors.textSecondary)
            
            Text("No tasks for today")
                .font(.system(size: Theme.FontSize.title))
                .foregroundColor(Theme.Colors.textPrimary)
            
            Text("Tap the + button to add your first task")
                .font(.system(size: Theme.FontSize.body))
                .foregroundColor(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(Theme.Spacing.xl)
        .neonCard()
    }
}

struct TaskRowView: View {
    let task: PlannerTask
    @ObservedObject var viewModel: DailyPlannerViewModel
    
    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            Button(action: {
                viewModel.toggleTaskCompletion(task)
            }) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 24))
                    .foregroundColor(task.isCompleted ? Theme.Colors.accent : Theme.Colors.textSecondary)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.system(size: Theme.FontSize.body, weight: .semibold))
                    .foregroundColor(Theme.Colors.textPrimary)
                    .strikethrough(task.isCompleted)
                
                if !task.description.isEmpty {
                    Text(task.description)
                        .font(.system(size: Theme.FontSize.caption))
                        .foregroundColor(Theme.Colors.textSecondary)
                        .lineLimit(2)
                }
                
                HStack(spacing: Theme.Spacing.sm) {
                    Label(task.priority.rawValue, systemImage: "flag.fill")
                        .font(.system(size: Theme.FontSize.caption))
                        .foregroundColor(priorityColor(task.priority))
                    
                    if let time = task.scheduledTime {
                        Label(time.timeFormatted(), systemImage: "clock")
                            .font(.system(size: Theme.FontSize.caption))
                            .foregroundColor(Theme.Colors.textSecondary)
                    }
                }
            }
            
            Spacer()
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.cardBackground)
        .cornerRadius(Theme.CornerRadius.md)
    }
    
    private func priorityColor(_ priority: PlannerTask.Priority) -> Color {
        switch priority {
        case .high: return .red
        case .medium: return Theme.Colors.accent
        case .low: return .green
        }
    }
}

struct AddTaskView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var viewModel: DailyPlannerViewModel
    
    @State private var title = ""
    @State private var description = ""
    @State private var priority: PlannerTask.Priority = .medium
    @State private var hasScheduledTime = false
    @State private var scheduledTime = Date()
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.Colors.background
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.Spacing.lg) {
                        NeonTextField("Task Title", text: $title, icon: "text.alignleft")
                        
                        NeonTextEditor("Description (optional)", text: $description)
                        
                        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                            Text("Priority")
                                .font(.system(size: Theme.FontSize.body, weight: .semibold))
                                .foregroundColor(Theme.Colors.textPrimary)
                            
                            HStack(spacing: Theme.Spacing.sm) {
                                ForEach(PlannerTask.Priority.allCases, id: \.self) { p in
                                    Button(action: { priority = p }) {
                                        Text(p.rawValue)
                                            .font(.system(size: Theme.FontSize.body))
                                            .foregroundColor(priority == p ? Theme.Colors.background : Theme.Colors.textPrimary)
                                            .padding(.horizontal, Theme.Spacing.md)
                                            .padding(.vertical, Theme.Spacing.sm)
                                            .background(priority == p ? Theme.Colors.accent : Theme.Colors.cardBackground)
                                            .cornerRadius(Theme.CornerRadius.sm)
                                    }
                                }
                            }
                        }
                        
                        Toggle(isOn: $hasScheduledTime) {
                            Text("Schedule Time")
                                .font(.system(size: Theme.FontSize.body))
                                .foregroundColor(Theme.Colors.textPrimary)
                        }
                        .padding(Theme.Spacing.md)
                        .background(Theme.Colors.cardBackground)
                        .cornerRadius(Theme.CornerRadius.md)
                        
                        if hasScheduledTime {
                            DatePicker("Time", selection: $scheduledTime, displayedComponents: [.hourAndMinute])
                                .datePickerStyle(WheelDatePickerStyle())
                                .labelsHidden()
                                .padding(Theme.Spacing.md)
                                .background(Theme.Colors.cardBackground)
                                .cornerRadius(Theme.CornerRadius.md)
                        }
                        
                        NeonButton("Add Task", icon: "plus") {
                            let task = PlannerTask(
                                title: title,
                                description: description,
                                scheduledTime: hasScheduledTime ? scheduledTime : nil,
                                priority: priority
                            )
                            viewModel.addTask(task)
                            presentationMode.wrappedValue.dismiss()
                        }
                        .disabled(title.isEmpty)
                        .opacity(title.isEmpty ? 0.5 : 1.0)
                    }
                    .padding(Theme.Spacing.md)
                }
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
