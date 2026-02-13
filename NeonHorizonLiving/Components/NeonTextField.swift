//
//  NeonTextField.swift
//  NeonHorizonLiving
//
//  Reusable text field component
//

import SwiftUI

struct NeonTextField: View {
    let placeholder: String
    @Binding var text: String
    let icon: String?
    
    init(_ placeholder: String, text: Binding<String>, icon: String? = nil) {
        self.placeholder = placeholder
        self._text = text
        self.icon = icon
    }
    
    var body: some View {
        HStack(spacing: Theme.Spacing.sm) {
            if let icon = icon {
                Image(systemName: icon)
                    .foregroundColor(Theme.Colors.accent)
            }
            
            TextField(placeholder, text: $text)
                .foregroundColor(Theme.Colors.textPrimary)
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.cardBackground)
        .cornerRadius(Theme.CornerRadius.md)
        .overlay(
            RoundedRectangle(cornerRadius: Theme.CornerRadius.md)
                .stroke(Theme.Colors.accent.opacity(0.3), lineWidth: 1)
        )
    }
}

struct NeonTextEditor: View {
    let placeholder: String
    @Binding var text: String
    
    init(_ placeholder: String, text: Binding<String>) {
        self.placeholder = placeholder
        self._text = text
    }
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            if text.isEmpty {
                Text(placeholder)
                    .foregroundColor(Theme.Colors.textSecondary)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 16)
            }
            
            TextEditor(text: $text)
                .foregroundColor(Theme.Colors.textPrimary)
                .padding(8)
                .background(Color.clear)
                .opacity(text.isEmpty ? 0.25 : 1.0)
        }
        .frame(minHeight: 100)
        .background(
            RoundedRectangle(cornerRadius: Theme.CornerRadius.md)
                .fill(Color(red: 0.031, green: 0.082, blue: 0.404, opacity: 0.3))
        )
        .overlay(
            RoundedRectangle(cornerRadius: Theme.CornerRadius.md)
                .stroke(Theme.Colors.accent.opacity(0.3), lineWidth: 1)
        )
    }
}
