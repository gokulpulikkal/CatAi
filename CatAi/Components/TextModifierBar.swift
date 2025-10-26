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
    let onClear: () -> Void

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 12) {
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
                .buttonStyle(.automatic)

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
                .buttonStyle(.automatic)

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
                .buttonStyle(.automatic)
            }
            .padding(12)
            .cornerRadius(12)
        }
    }
}

#Preview("Model Available") {
    VStack(spacing: 20) {
        TextModifierBar(
            pastedText: "Sample text for proofreading",
            onProofread: { print("Proofread") },
            onRewrite: { print("Rewrite") },
            onClear: { print("Clear") }
        )
    }
    .padding()
}
