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
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(iconColor)
                Text(buttonText)
                    .font(.caption2)
                    .fontWeight(.medium)
                    .foregroundStyle(textColor)
            }
            .frame(width: 70, height: 50)
            .background(backgroundColor, in: .rect(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(borderColor, lineWidth: 0.5)
            )
        }
        .buttonStyle(CustomButtonStyle())
    }
    
    private var iconColor: Color {
        if tintColor == .red {
            return .red
        } else {
            return .primary
        }
    }
    
    private var textColor: Color {
        if tintColor == .red {
            return .red
        } else {
            return .primary
        }
    }
    
    private var backgroundColor: Material {
        .regularMaterial
    }
    
    private var borderColor: Color {
        if tintColor == .red {
            return .red.opacity(0.2)
        } else {
            return .primary.opacity(0.1)
        }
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

struct CustomButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .opacity(configuration.isPressed ? 0.8 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}
