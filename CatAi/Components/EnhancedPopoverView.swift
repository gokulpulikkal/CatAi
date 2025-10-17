//
//  EnhancedPopoverView.swift
//  CatAi
//
//  Created on 10/16/25.
//

import SwiftUI
import Combine
import FoundationModels

struct EnhancedPopoverView: View {
    @State private var pastedText: String = PasteboardStore.shared.currentPastedText
    @State private var cancellable: AnyCancellable?
    @State private var checker = ModelAvailabilityChecker()
    
    var body: some View {
        VStack(spacing: 16) {
            // Show model status if not available
            if case .available = checker.availability {
                // Model is available, show normal content
                ModelAwarePastedContentView(pastedText: pastedText)
                    .frame(minWidth: 300)
            } else {
                // Model is not available, show status and limited functionality
                VStack(spacing: 12) {
                    ModelStatusView()
                    
                    // Still show the pasted content, but with limited functionality
                    ScrollView {
                        Text(pastedText.isEmpty ? "No content pasted yet" : pastedText)
                            .font(.body)
                            .multilineTextAlignment(.leading)
                            .textSelection(.enabled)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(Color.secondary.opacity(0.1))
                            .cornerRadius(8)
                    }
                    .frame(maxWidth: 400, maxHeight: 300)
                    
                    // Show a message about limited functionality
                    Text("AI features are not available. Text display and copying still work.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.top, 4)
                }
                .frame(minWidth: 300)
            }
        }
        .padding()
        .onAppear {
            pastedText = PasteboardStore.shared.currentPastedText
            cancellable = PasteboardStore.shared.pastedTextPublisher.sink { newText in
                pastedText = newText
            }
        }
        .onDisappear {
            cancellable?.cancel()
        }
    }
}

#Preview {
    EnhancedPopoverView()
        .frame(width: 400, height: 500)
}
