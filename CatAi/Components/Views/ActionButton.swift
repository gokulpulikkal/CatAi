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
    let tintColor: Color
    
    init(action: @escaping () -> Void, buttonImage: String, buttonText: String, tintColor: Color = .gray) {
        self.action = action
        self.buttonImage = buttonImage
        self.buttonText = buttonText
        self.tintColor = tintColor
    }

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
        .tint(tintColor.opacity(0.16))
    }
}

#Preview {
    VStack {
        ActionButton(action: {}, buttonImage: "magnifyingglass", buttonText: "Proofread")
            .padding()
        
        ActionButton(action: {}, buttonImage: "magnifyingglass", buttonText: "Proofread", tintColor: .red)
            .padding()
    }
}
