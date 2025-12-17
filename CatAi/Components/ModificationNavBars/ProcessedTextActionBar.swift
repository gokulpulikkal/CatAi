//
//  ProcessedTextActionBar.swift
//  CatAi
//
//  Created on 10/26/25.
//

import SwiftUI

struct ProcessedTextActionBar: View {
    let onRevert: () -> Void
    let onCopy: () -> Void
    let onClear: () -> Void

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 12) {
                ActionButton(action: onRevert, buttonImage: "arrow.uturn.backward", buttonText: "Revert")
                ActionButton(action: onCopy, buttonImage: "doc.on.doc", buttonText: "Copy")
                ActionButton(action: onClear, buttonImage: "trash", buttonText: "Clear", tintColor: .red)
            }
            .padding(12)
            .cornerRadius(12)
        }
    }
}

#Preview {
    ProcessedTextActionBar(
        onRevert: { print("Revert") },
        onCopy: { print("Copy") },
        onClear: { print("Clear") }
    )
    .padding()
}
