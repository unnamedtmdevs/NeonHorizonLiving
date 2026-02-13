//
//  Theme.swift
//  NeonHorizonLiving
//
//  Core theme layer for consistent styling
//

import SwiftUI

struct Theme {
    // MARK: - Colors
    struct Colors {
        static let background = Color("BackgroundColor")
        static let accent = Color("AccentColor")
        static let cardBackground = Color.white.opacity(0.1)
        static let textPrimary = Color.white
        static let textSecondary = Color.white.opacity(0.7)
    }
    
    // MARK: - Spacing
    struct Spacing {
        static let xs: CGFloat = 8
        static let sm: CGFloat = 12
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
    }
    
    // MARK: - Corner Radius
    struct CornerRadius {
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 20
    }
    
    // MARK: - Font Sizes
    struct FontSize {
        static let caption: CGFloat = 12
        static let body: CGFloat = 16
        static let title: CGFloat = 20
        static let largeTitle: CGFloat = 28
    }
}
