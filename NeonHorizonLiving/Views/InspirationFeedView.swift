//
//  InspirationFeedView.swift
//  NeonHorizonLiving
//
//  Inspirational content feed view
//

import SwiftUI

struct InspirationFeedView: View {
    @State private var posts: [InspirationPost] = []
    @State private var selectedCategory: InspirationPost.Category?
    
    var body: some View {
        ZStack {
            Theme.Colors.background
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                headerView
                categoryFilterView
                
                ScrollView {
                    VStack(spacing: Theme.Spacing.md) {
                        ForEach(filteredPosts) { post in
                            InspirationPostCard(post: post)
                        }
                    }
                    .padding(Theme.Spacing.md)
                }
            }
        }
        .onAppear {
            loadPosts()
        }
    }
    
    private var headerView: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Inspiration")
                .font(.system(size: Theme.FontSize.largeTitle, weight: .bold))
                .foregroundColor(Theme.Colors.textPrimary)
            
            Text("Daily dose of motivation")
                .font(.system(size: Theme.FontSize.body))
                .foregroundColor(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background)
    }
    
    private var categoryFilterView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Theme.Spacing.sm) {
                Button(action: { selectedCategory = nil }) {
                    Text("All")
                        .font(.system(size: Theme.FontSize.body))
                        .foregroundColor(selectedCategory == nil ? Theme.Colors.background : Theme.Colors.textPrimary)
                        .padding(.horizontal, Theme.Spacing.md)
                        .padding(.vertical, Theme.Spacing.sm)
                        .background(selectedCategory == nil ? Theme.Colors.accent : Theme.Colors.cardBackground)
                        .cornerRadius(Theme.CornerRadius.md)
                }
                
                ForEach(InspirationPost.Category.allCases, id: \.self) { category in
                    Button(action: { selectedCategory = category }) {
                        HStack(spacing: 4) {
                            Image(systemName: category.iconName)
                            Text(category.rawValue)
                        }
                        .font(.system(size: Theme.FontSize.body))
                        .foregroundColor(selectedCategory == category ? Theme.Colors.background : Theme.Colors.textPrimary)
                        .padding(.horizontal, Theme.Spacing.md)
                        .padding(.vertical, Theme.Spacing.sm)
                        .background(selectedCategory == category ? Theme.Colors.accent : Theme.Colors.cardBackground)
                        .cornerRadius(Theme.CornerRadius.md)
                    }
                }
            }
            .padding(.horizontal, Theme.Spacing.md)
        }
        .padding(.bottom, Theme.Spacing.sm)
    }
    
    private var filteredPosts: [InspirationPost] {
        if let category = selectedCategory {
            return posts.filter { $0.category == category }
        }
        return posts
    }
    
    private func loadPosts() {
        posts = [
            InspirationPost(
                title: "The Power of Small Steps",
                content: "Success isn't always about greatness. It's about consistency. Consistent hard work leads to success. Greatness will come. Take one small step today towards your goal, and watch how those steps accumulate into remarkable achievements.",
                category: .motivation,
                author: "Neon Horizon"
            ),
            InspirationPost(
                title: "Mindful Living",
                content: "Being present in the moment is a gift to yourself. When you practice mindfulness, you create space for clarity, peace, and genuine happiness. Take a deep breath, observe your surroundings, and appreciate the now.",
                category: .mindfulness,
                author: "Neon Horizon"
            ),
            InspirationPost(
                title: "Focus on What Matters",
                content: "Productivity isn't about doing more things—it's about doing the right things. Identify your top priorities, eliminate distractions, and give your full attention to what truly moves the needle in your life.",
                category: .productivity,
                author: "Neon Horizon"
            ),
            InspirationPost(
                title: "Nourish Your Body and Mind",
                content: "True wellness comes from balance. Take care of your physical health through movement and nutrition, while nurturing your mental health through rest, reflection, and positive connections. Your body and mind are interconnected—honor both.",
                category: .wellness,
                author: "Neon Horizon"
            ),
            InspirationPost(
                title: "Define Your Own Success",
                content: "Success looks different for everyone. Don't measure your journey by someone else's milestones. Set goals that align with your values, celebrate your unique progress, and remember that the path to success is as important as the destination.",
                category: .success,
                author: "Neon Horizon"
            ),
            InspirationPost(
                title: "Embrace the Journey",
                content: "Every expert was once a beginner. Every master started with the basics. Don't be discouraged by how far you have to go—be inspired by how far you've come. Growth happens in the journey, not just the destination.",
                category: .inspiration,
                author: "Neon Horizon"
            ),
            InspirationPost(
                title: "Build Momentum Daily",
                content: "Motivation gets you started, but habits keep you going. Create a daily routine that supports your goals. Even on days when motivation is low, your habits will carry you forward. Small actions, done consistently, create massive results.",
                category: .motivation,
                author: "Neon Horizon"
            ),
            InspirationPost(
                title: "Practice Gratitude",
                content: "Gratitude transforms what we have into enough. Take time each day to acknowledge the good in your life. This simple practice shifts your focus from what's missing to what's present, creating a foundation for lasting happiness.",
                category: .mindfulness,
                author: "Neon Horizon"
            )
        ]
    }
}

struct InspirationPostCard: View {
    let post: InspirationPost
    @State private var isExpanded = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
            HStack {
                Image(systemName: post.category.iconName)
                    .foregroundColor(Theme.Colors.accent)
                
                Text(post.category.rawValue)
                    .font(.system(size: Theme.FontSize.caption, weight: .semibold))
                    .foregroundColor(Theme.Colors.accent)
                
                Spacer()
                
                Text(post.publishedDate.formatted())
                    .font(.system(size: Theme.FontSize.caption))
                    .foregroundColor(Theme.Colors.textSecondary)
            }
            
            Text(post.title)
                .font(.system(size: Theme.FontSize.title, weight: .bold))
                .foregroundColor(Theme.Colors.textPrimary)
            
            Text(post.content)
                .font(.system(size: Theme.FontSize.body))
                .foregroundColor(Theme.Colors.textSecondary)
                .lineLimit(isExpanded ? nil : 3)
            
            Button(action: {
                withAnimation {
                    isExpanded.toggle()
                }
            }) {
                Text(isExpanded ? "Show Less" : "Read More")
                    .font(.system(size: Theme.FontSize.body, weight: .semibold))
                    .foregroundColor(Theme.Colors.accent)
            }
            
            HStack {
                Text("By \(post.author)")
                    .font(.system(size: Theme.FontSize.caption))
                    .foregroundColor(Theme.Colors.textSecondary)
                
                Spacer()
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.cardBackground)
        .cornerRadius(Theme.CornerRadius.md)
    }
}
