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
        VStack(alignment: .leading, spacing: 8) {
            Text("Pasted Content")
                .font(.headline)
                .foregroundColor(.secondary)

            ScrollView {
                Text(pastedText.isEmpty ? "No content pasted yet" : pastedText)
                    .font(.body)
                    .textSelection(.enabled)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.secondary.opacity(0.1))
                    .cornerRadius(8)
            }
            .frame(maxHeight: 200)
        }
    }
}
