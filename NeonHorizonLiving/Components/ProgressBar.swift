//
//  ProgressBar.swift
//  NeonHorizonLiving
//
//  Reusable progress bar component
//

import SwiftUI

struct ProgressBar: View {
    let progress: Double
    let height: CGFloat
    let backgroundColor: Color
    let foregroundColor: Color
    
    init(
        progress: Double,
        height: CGFloat = 8,
        backgroundColor: Color = Theme.Colors.cardBackground,
        foregroundColor: Color = Theme.Colors.accent
    ) {
        self.progress = min(max(progress, 0), 1.0)
        self.height = height
        self.backgroundColor = backgroundColor
        self.foregroundColor = foregroundColor
    }
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: height / 2)
                    .fill(backgroundColor)
                    .frame(height: height)
                
                RoundedRectangle(cornerRadius: height / 2)
                    .fill(foregroundColor)
                    .frame(width: geometry.size.width * CGFloat(progress), height: height)
            }
        }
        .frame(height: height)
    }
}
