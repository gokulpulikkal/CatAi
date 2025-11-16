//
//  ActionButton.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 11/16/25.
//

import SwiftUI

struct ActionButton: View {
    let action: () -> Void
    let buttonImage: String
    let buttonText: String

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: buttonImage)
                    .font(.system(size: 16))
                    .foregroundStyle(.primary)
                Text(buttonText)
                    .font(.caption2)
                    .foregroundStyle(.primary)
            }
            .frame(width: 70, height: 40)
        }
        .buttonStyle(.glass)
    }
}

#Preview {
    ActionButton(action: {}, buttonImage: "magnifyingglass", buttonText: "Proofread")
}
