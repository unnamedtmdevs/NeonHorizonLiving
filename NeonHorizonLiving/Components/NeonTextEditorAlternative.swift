//
//  NeonTextEditorAlternative.swift
//  NeonHorizonLiving
//
//  Alternative TextEditor with full control (iOS 15.6 compatible)
//

import SwiftUI
import UIKit

// MARK: - UIViewRepresentable версия (если основная не работает)
struct CustomTextEditor: UIViewRepresentable {
    @Binding var text: String
    var placeholder: String
    var textColor: UIColor
    var backgroundColor: UIColor
    var placeholderColor: UIColor
    
    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.delegate = context.coordinator
        textView.font = .systemFont(ofSize: 16)
        textView.backgroundColor = backgroundColor
        textView.textColor = textColor
        textView.textContainerInset = UIEdgeInsets(top: 8, left: 8, bottom: 8, right: 8)
        
        // Add placeholder
        if text.isEmpty {
            textView.text = placeholder
            textView.textColor = placeholderColor
        }
        
        return textView
    }
    
    func updateUIView(_ uiView: UITextView, context: Context) {
        if uiView.text != text && !text.isEmpty {
            uiView.text = text
            uiView.textColor = textColor
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UITextViewDelegate {
        var parent: CustomTextEditor
        
        init(_ parent: CustomTextEditor) {
            self.parent = parent
        }
        
        func textViewDidBeginEditing(_ textView: UITextView) {
            if textView.textColor == parent.placeholderColor {
                textView.text = ""
                textView.textColor = parent.textColor
            }
        }
        
        func textViewDidEndEditing(_ textView: UITextView) {
            if textView.text.isEmpty {
                textView.text = parent.placeholder
                textView.textColor = parent.placeholderColor
            }
        }
        
        func textViewDidChange(_ textView: UITextView) {
            if textView.textColor == parent.textColor {
                parent.text = textView.text
            }
        }
    }
}

// MARK: - Обёртка для использования в SwiftUI
struct NeonTextEditorRobust: View {
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        CustomTextEditor(
            text: $text,
            placeholder: placeholder,
            textColor: UIColor.white,
            backgroundColor: UIColor(red: 0.031, green: 0.082, blue: 0.404, alpha: 0.3),
            placeholderColor: UIColor.white.withAlphaComponent(0.5)
        )
        .frame(minHeight: 100)
        .cornerRadius(Theme.CornerRadius.md)
        .overlay(
            RoundedRectangle(cornerRadius: Theme.CornerRadius.md)
                .stroke(Color(UIColor(red: 0.988, green: 0.847, blue: 0.149, alpha: 0.3)), lineWidth: 1)
        )
    }
}

// MARK: - Preview
#Preview {
    VStack {
        Text("Alternative TextEditor")
            .foregroundColor(.white)
        
        NeonTextEditorRobust(placeholder: "Enter description...", text: .constant(""))
            .padding()
    }
    .background(Color(red: 0.031, green: 0.082, blue: 0.404))
}
