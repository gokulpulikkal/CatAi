//
//  CatAIContentView.swift
//  CatAi
//
//  Created on 10/16/25.
//

import FoundationModels
import SwiftUI

struct CatAIContentView: View {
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
                    ProcessedTextActionBar(
                        onRevert: {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                showingProcessed = false
                            }
                        },
                        onCopy: {
                            if let processedText = processedText {
                                PasteboardStore.shared.copyToClipboard(processedText)
                            }
                        },
                        onClear: handleClear
                    )
                } else {
                    // Show Proofread, Rewrite, and Clear buttons when showing original text
                    TextModifierBar(
                        pastedText: pastedText,
                        onProofread: handleProofread,
                        onRewrite: handleRewrite,
                        onCustom: handleCustom,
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
            .frame(maxHeight: 600)
        }
        .onChange(of: pastedText) { oldValue, newValue in
            guard !oldValue.isEmpty, !newValue.isEmpty else { return }
            setNotProcessedState()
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

    private func handleCustom(prompt: String) {
        Task {
            await performAITask(type: .custom(prompt: prompt))
        }
    }

    private func handleClear() {
        withAnimation(.easeInOut(duration: 0.2)) {
            pastedText = ""
            setNotProcessedState()
        }
    }

    private func setNotProcessedState() {
        processedText = nil
        showingProcessed = false
        isProcessing = false
    }

    private enum AITaskType {
        case proofread
        case rewrite
        case custom(prompt: String)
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
            case .custom(let customPrompt):
                prompt = """
                \(customPrompt)

                Text:
                \(pastedText)
                """
            }

            let response = try await session.respond(to: prompt, generating: TransformedText.self)
            processedText = response.content.transformedText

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
        Haouve a wonderfulll dey
        """

        var body: some View {
            CatAIContentView(pastedText: $sampleText)
                .frame(width: 450, height: 600)
        }
    }

    return PreviewWrapper()
}
