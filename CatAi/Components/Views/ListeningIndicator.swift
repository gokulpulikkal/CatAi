//
//  ListeningIndicator.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 11/20/25.
//

import SwiftUI

struct ListeningIndicator: View {
    // MARK: - Properties

    @State private var isAnimating = false
    @State private var ringScale: CGFloat = 0.5
    @State private var ringOpacity: Double = 0.8

    let isListening: Bool
    let onToggle: () -> Void
    let onClose: () -> Void

    // MARK: - Init

    init(
        isListening: Bool,
        onToggle: @escaping () -> Void,
        onClose: @escaping () -> Void
    ) {
        self.isListening = isListening
        self.onToggle = onToggle
        self.onClose = onClose
    }

    // MARK: - Body

    var body: some View {
        HStack(spacing: 12) {
            // Listening indicator button
            Button(action: onToggle) {
                HStack(spacing: 8) {
                    Circle()
                        .fill(isListening ? Color.red : Color.gray)
                        .frame(width: 8, height: 8)
                        .scaleEffect(isListening && isAnimating ? 1.2 : 1.0)
                        .shadow(
                            color: isListening ? Color.red.opacity(0.6) : Color.clear,
                            radius: isListening && isAnimating ? 4 : 0
                        )

                    // Status text
                    Text(isListening ? "Listening" : "Paused")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(.primary)
                }
                .padding(.horizontal, 2)
                .padding(.vertical, 6)
            }
            

            // Close button
            Button(
                "Quit",
                systemImage: "xmark.circle.fill"
            ) {
                onClose()
            }
            .labelStyle(.iconOnly)
            .buttonStyle(.plain)
            .padding(6)
            .help("Close")
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
        .onAppear {
            if isListening {
                startAnimations()
            }
        }
        .onChange(of: isListening) { _, newValue in
            if newValue {
                startAnimations()
            } else {
                stopAnimations()
            }
        }
    }

    // MARK: - Private Methods

    private func startAnimations() {
        // Pulsing animation for the dot
        withAnimation(.easeInOut(duration: 0.5).repeatForever(autoreverses: true)) {
            isAnimating = true
        }
    }

    private func stopAnimations() {
        withAnimation(.easeOut(duration: 0.1)) {
            isAnimating = false
            ringScale = 0.5
            ringOpacity = 0
        }
    }
}

// MARK: - Preview

#Preview("Listening State") {
    VStack(spacing: 30) {
        ListeningIndicator(
            isListening: true,
            onToggle: { print("Toggle listening") },
            onClose: { print("Close") }
        )

        ListeningIndicator(
            isListening: false,
            onToggle: { print("Toggle listening") },
            onClose: { print("Close") }
        )
    }
    .padding(40)
    .frame(width: 300, height: 200)
}

#Preview("Interactive Demo") {
    ListeningIndicatorDemo()
}

// MARK: - Demo View for Preview

private struct ListeningIndicatorDemo: View {
    @State private var isListening = true
    @State private var isVisible = true

    var body: some View {
        VStack(spacing: 20) {
            if isVisible {
                ListeningIndicator(
                    isListening: isListening,
                    onToggle: {
                        isListening.toggle()
                        print("Listening: \(isListening)")
                    },
                    onClose: {
                        isVisible = false
                        print("Closed")
                    }
                )
            }

            if !isVisible {
                Button("Show Indicator") {
                    isVisible = true
                    isListening = true
                }
                .buttonStyle(.borderedProminent)
            }

            Text("Click the indicator to toggle listening state")
                .font(.caption)
                .foregroundStyle(.secondary)

            Text("Click the X button to close")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(40)
        .frame(width: 400, height: 300)
        .background(
            LinearGradient(
                colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }
}
