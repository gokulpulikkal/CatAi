//
//  ModelAwarePastedContentView.swift
//  CatAi
//
//  Created on 10/16/25.
//

import SwiftUI
import FoundationModels

struct ModelAwarePastedContentView: View {
    let pastedText: String
    @State private var isProcessing = false
    @State private var processedText: String?
    
    var body: some View {
        VStack(alignment: .center, spacing: 12) {
            if !pastedText.isEmpty {
                ModelAwareTextModifierBar(
                    pastedText: pastedText,
                    onProofread: handleProofread,
                    onRewrite: handleRewrite
                )
            }

            ScrollView {
                VStack(alignment: .leading, spacing: 8) {
                    // Original text
                    Text(pastedText.isEmpty ? "No content pasted yet" : pastedText)
                        .font(.body)
                        .multilineTextAlignment(.leading)
                        .textSelection(.enabled)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color.secondary.opacity(0.1))
                        .cornerRadius(8)
                    
                    // Processed text (if any)
                    if let processedText = processedText {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("AI Result:")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.blue)
                            
                            Text(processedText)
                                .font(.body)
                                .multilineTextAlignment(.leading)
                                .textSelection(.enabled)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(Color.blue.opacity(0.05))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.blue.opacity(0.3), lineWidth: 1)
                                )
                        }
                    }
                    
                    // Loading indicator
                    if isProcessing {
                        HStack {
                            ProgressView()
                                .scaleEffect(0.7)
                            Text("Processing with AI...")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding()
                    }
                }
            }
            .frame(maxWidth: 400, maxHeight: 600)
        }
    }

    private func handleProofread() {
        Task {
            await performAITask(type: .proofread)
        }
    }

    private func handleRewrite() {
        Task {
            await performAITask(type: .rewrite)
        }
    }
    
    private enum AITaskType {
        case proofread
        case rewrite
    }
    
    @MainActor
    private func performAITask(type: AITaskType) async {
        guard !pastedText.isEmpty else { return }
        
        isProcessing = true
        processedText = nil
        
        do {
            let instructions = """
            Your job is to proofread or rewrite text for the user.
            Fix grammar, spelling, and punctuation errors.
            Improve clarity and tone while keeping the original meaning.
            """

            let session = LanguageModelSession(instructions: instructions)
            
            let prompt: String
            switch type {
            case .proofread:
                prompt = """
                Text to proofread:
                \(pastedText)
                """
            case .rewrite:
                prompt = """
                Text to rewrite:
                \(pastedText)
                """
            }
            
            let response = try await session.respond(to: prompt)
            processedText = response.content
            
        } catch {
            processedText = "Error: \(error.localizedDescription)"
        }
        
        isProcessing = false
    }
}

#Preview {
    ModelAwarePastedContentView(pastedText: """
        This is a sample text with somee erors and could be improved. 
        It has grammatical mistakes and could benfit from some proofreading.
        """)
        .frame(width: 450, height: 600)
}
