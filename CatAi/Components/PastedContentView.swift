//
//  PastedContentView.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/8/25.
//

import SwiftUI

struct PastedContentView: View {
    let pastedText: String

    var body: some View {
        VStack(alignment: .center, spacing: 12) {
            if !pastedText.isEmpty {
                TextModifierBar(
                    onProofread: handleProofread,
                    onRewrite: handleRewrite
                )
            }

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
            .frame(maxWidth: 400, maxHeight: 600)
        }
    }

    private func handleProofread() {
        print("Proofread tapped")
    }

    private func handleRewrite() {
        print("Rewrite tapped")
    }
}
