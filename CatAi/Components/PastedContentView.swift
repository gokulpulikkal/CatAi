//
//  ModelAwarePastedContentView.swift
//  CatAi
//
//  Created on 10/16/25.
//

import FoundationModels
import SwiftUI

struct PastedContentView: View {
    @Binding var pastedText: String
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
                if showingProcessed {
                    // Show Revert, Copy, and Clear buttons when processed text is available
                    HStack(spacing: 12) {
                        Button(action: {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                showingProcessed = false
                            }
                        }) {
                            VStack(spacing: 4) {
                                Image(systemName: "arrow.uturn.backward")
                                    .font(.system(size: 16))
                                    .foregroundColor(.primary)
                                Text("Revert")
                                    .font(.caption2)
                                    .foregroundColor(.primary)
                            }
                            .frame(width: 70)
                        }
                        .buttonStyle(.automatic)

                        Button(action: {
                            if let processedText = processedText {
                                PasteboardStore.shared.copyToClipboard(processedText)
                            }
                        }) {
                            VStack(spacing: 4) {
                                Image(systemName: "doc.on.doc")
                                    .font(.system(size: 16))
                                    .foregroundColor(.primary)
                                Text("Copy")
                                    .font(.caption2)
                                    .foregroundColor(.primary)
                            }
                            .frame(width: 70)
                        }
                        .buttonStyle(.automatic)

                        Button(action: {
                            handleClear()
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
                        .buttonStyle(.automatic)
                    }
                    .padding(12)
                    .cornerRadius(12)
                } else {
                    // Show Proofread, Rewrite, and Clear buttons when showing original text
                    TextModifierBar(
                        pastedText: pastedText,
                        onProofread: handleProofread,
                        onRewrite: handleRewrite,
                        onClear: handleClear
                    )
                }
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
                            .opacity(isProcessing ? 0.01 : 1)

                        // Shimmer overlay during processing
                        if isProcessing {
                            ShimmerView()
                                .cornerRadius(8)
                        }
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

    private func handleClear() {
        withAnimation(.easeInOut(duration: 0.2)) {
            pastedText = ""
            processedText = nil
            showingProcessed = false
            isProcessing = false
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
    struct PreviewWrapper: View {
        @State private var sampleText = """
        This is a sample text with somee erors and could be improved.
        It has grammatical mistakes and could benfit from some proofreading.
        """

        var body: some View {
            PastedContentView(pastedText: $sampleText)
                .frame(width: 450, height: 600)
        }
    }

    return PreviewWrapper()
}
