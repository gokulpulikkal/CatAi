//
//  ModelAwareTextModifierBar.swift
//  CatAi
//
//  Created on 10/16/25.
//

import FoundationModels
import SwiftUI

struct TextModifierBar: View {
    let pastedText: String
    let onProofread: () -> Void
    let onRewrite: () -> Void
    let onCustom: (String) -> Void
    let onClear: () -> Void

    @State private var isCustomPromptExpanded = false
    @AppStorage("customPromptText") private var customPromptText = ""
    @State private var currentPrompt = ""

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 12) {
                ActionButton(action: onProofread, buttonImage: "magnifyingglass", buttonText: "Proofread")
                ActionButton(action: onRewrite, buttonImage: "arrow.clockwise", buttonText: "Rewrite")
                ActionButton(
                    action: {
                        isCustomPromptExpanded.toggle()
                        if isCustomPromptExpanded, currentPrompt.isEmpty {
                            currentPrompt = customPromptText
                        }
                    },
                    buttonImage: "wand.and.sparkles.inverse",
                    buttonText: "Custom"
                )
                ActionButton(action: onClear, buttonImage: "trash", buttonText: "Clear", tintColor: .red)
            }
            .padding(12)
            .cornerRadius(12)
            if isCustomPromptExpanded {
                HStack(spacing: 8) {
                    TextField("Enter custom prompt...", text: $currentPrompt)
                        .textFieldStyle(.roundedBorder)
                        .font(.body)

                    Button(action: {
                        guard !currentPrompt.isEmpty else { return }
                        customPromptText = currentPrompt
                        onCustom(currentPrompt)
                        isCustomPromptExpanded = false
                    }) {
                        Image(systemName: "arrow.forward.circle")
                            .font(.system(size: 16))
                            .foregroundStyle(.primary)
                            .frame(width: 15, height: 15)
                    }
                    .disabled(currentPrompt.isEmpty)
                }
                .padding(.horizontal, 12)
                .padding(.bottom, 12)
                .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
        .animation(.easeInOut(duration: 0.2), value: isCustomPromptExpanded)
    }
}

#Preview("Model Available") {
    VStack(spacing: 20) {
        TextModifierBar(
            pastedText: "Som veri wrang test her",
            onProofread: { print("Proofread") },
            onRewrite: { print("Rewrite") },
            onCustom: { prompt in print("Custom: \(prompt)") },
            onClear: { print("Clear") }
        )
    }
    .padding()
}
