//
//  ModelAwarePastedContentView.swift
//  CatAi
//
//  Created on 10/16/25.
//

import SwiftUI
import FoundationModels

struct PastedContentView: View {
    let pastedText: String
    @State private var isProcessing = false
    @State private var processedText: String?
    @State private var currentDisplayText: String?
    @State private var showingProcessed = false
    
    private var displayText: String {
        if showingProcessed, let processedText = processedText {
            return processedText
        }
        return pastedText
    }
    
    var body: some View {
        VStack(alignment: .center, spacing: 12) {
            if !pastedText.isEmpty {
                TextModifierBar(
                    pastedText: pastedText,
                    onProofread: handleProofread,
                    onRewrite: handleRewrite
                )
                .disabled(showingProcessed)
            }

            ScrollView {
                VStack(alignment: .leading, spacing: 8) {
                    // Main text display with shimmer overlay
                    ZStack {
                        Text(pastedText.isEmpty ? "No content pasted yet" : displayText)
                            .font(.body)
                            .multilineTextAlignment(.leading)
                            .textSelection(.enabled)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(showingProcessed ? Color.blue.opacity(0.05) : Color.secondary.opacity(0.1))
                            .overlay(
                                showingProcessed ? 
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.blue.opacity(0.3), lineWidth: 1) : nil
                            )
                            .cornerRadius(8)
                            .opacity(isProcessing ? 0.01: 1)
                        
                        // Shimmer overlay during processing
                        if isProcessing {
                            ShimmerView()
                                .cornerRadius(8)
                        }
                    }
                    
                    // Action buttons when text is processed
                    if showingProcessed {
                        HStack(spacing: 12) {
                            Button("Revert") {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    showingProcessed = false
                                }
                            }
                            .buttonStyle(.bordered)
                            
                            Button("Copy") {
                                if let processedText = processedText {
                                    NSPasteboard.general.clearContents()
                                    NSPasteboard.general.setString(processedText, forType: .string)
                                }
                            }
                            .buttonStyle(.borderedProminent)
                            
                            Spacer()
                        }
                        .padding(.horizontal)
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
            
            // Animate to show the processed text
            withAnimation(.easeInOut(duration: 0.4)) {
                showingProcessed = true
            }
            
        } catch {
            processedText = "Error: \(error.localizedDescription)"
            withAnimation(.easeInOut(duration: 0.4)) {
                showingProcessed = true
            }
        }
        
        isProcessing = false
    }
}

#Preview {
    PastedContentView(pastedText: """
        This is a sample text with somee erors and could be improved.
        It has grammatical mistakes and could benfit from some proofreading.
        """)
        .frame(width: 450, height: 600)
}
