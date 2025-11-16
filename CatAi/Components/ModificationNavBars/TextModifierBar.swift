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
            HStack(spacing: 2) {
                Button(action: {
                    onProofread()
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 16))
                            .foregroundColor(.primary)
                        Text("Proofread")
                            .font(.caption2)
                            .foregroundColor(.primary)
                    }
                    .frame(width: 70)
                }
                .buttonStyle(.glass)

                Button(action: {
                    onRewrite()
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: "arrow.clockwise")
                            .font(.system(size: 16))
                            .foregroundColor(.primary)
                        Text("Rewrite")
                            .font(.caption2)
                            .foregroundColor(.primary)
                    }
                    .frame(width: 70)
                }
                .buttonStyle(.glass)
                
                Button(action: {
                    isCustomPromptExpanded.toggle()
                    if isCustomPromptExpanded && currentPrompt.isEmpty {
                        currentPrompt = customPromptText
                    }
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: "square.and.pencil")
                            .font(.system(size: 16))
                            .foregroundColor(.primary)
                        Text("Custom")
                            .font(.caption2)
                            .foregroundColor(.primary)
                    }
                    .frame(width: 70)
                }
                .buttonStyle(.glass)

                Button(action: {
                    onClear()
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: "trash")
                            .font(.system(size: 16))
                            .foregroundColor(.red)
                        Text("Clear")
                            .font(.caption2)
                            .foregroundColor(.red)
                    }
                    .frame(width: 70)
                }
                .buttonStyle(.glass)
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
                        Image(systemName: "paperplane.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.white)
                            .frame(width: 36, height: 36)
                            .background(currentPrompt.isEmpty ? Color.gray : Color.blue)
                            .cornerRadius(8)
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
