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
                Button(action: {
                    onRevert()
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
                    onCopy()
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

#Preview {
    ProcessedTextActionBar(
        onRevert: { print("Revert") },
        onCopy: { print("Copy") },
        onClear: { print("Clear") }
    )
    .padding()
}
