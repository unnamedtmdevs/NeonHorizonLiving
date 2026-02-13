//
//  Extensions.swift
//  NeonHorizonLiving
//
//  Utility extensions
//

import SwiftUI

// MARK: - Date Extensions
extension Date {
    func formatted(style: DateFormatter.Style = .medium) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = style
        formatter.timeStyle = .none
        return formatter.string(from: self)
    }
    
    func timeFormatted() -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        formatter.dateStyle = .none
        return formatter.string(from: self)
    }
    
    var startOfDay: Date {
        Calendar.current.startOfDay(for: self)
    }
}

// MARK: - View Extensions
extension View {
    func neonCard() -> some View {
        self
            .padding(Theme.Spacing.md)
            .background(Theme.Colors.cardBackground)
            .cornerRadius(Theme.CornerRadius.md)
    }
    
    func neonButton() -> some View {
        self
            .padding(.horizontal, Theme.Spacing.lg)
            .padding(.vertical, Theme.Spacing.sm)
            .background(Theme.Colors.accent)
            .foregroundColor(Theme.Colors.background)
            .cornerRadius(Theme.CornerRadius.md)
            .font(.system(size: Theme.FontSize.body, weight: .semibold))
    }
}
