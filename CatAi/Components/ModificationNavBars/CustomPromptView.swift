//
//  CustomPromptView.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 11/19/25.
//

import SwiftUI

struct CustomPromptView: View {
    @Binding var text: String
    var onSubmit: () -> Void = {}

    let gradient = LinearGradient(
        colors: [Color(red: 0.5, green: 0.4, blue: 0.9), Color(red: 0.4, green: 0.3, blue: 0.8)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    let backgroundGradient = LinearGradient(
        colors: [Color(red: 0.1, green: 0.6, blue: 0.7), Color(red: 0.4, green: 0.3, blue: 0.8)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    var body: some View {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 10) {
                    // Settings button
                    Button(action: {
                        // Settings action
                    }) {
                        Image(systemName: "burst")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 20, height: 30)
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                    .background(
                        gradient.opacity(0.1)
                            .glassEffect(.regular.interactive(), in: .rect(cornerRadius: 16))
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    // Text input field
                    TextField("Describe how to transform the text...", text: $text)
                        .textFieldStyle(.plain)
                        .font(.system(size: 12))
                        .foregroundStyle(.white.opacity(0.9))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .glassEffect(.regular.interactive(), in: .rect(cornerRadius: 16))
                        .tint(gradient.opacity(0.19))
                        .onSubmit {
                            if !text.isEmpty {
                                onSubmit()
                            }
                        }

                    // Submit button
                    Button(action: {
                        guard !text.isEmpty else { return }
                        onSubmit()
                    }) {
                        Image(systemName: "arrow.right")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 20, height: 25)
                    }
                    .background(
                        backgroundGradient
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .disabled(text.isEmpty)
                    .opacity(text.isEmpty ? 0.5 : 1)
                }
                // Examples text
                Text("Examples: \"make it funnier\", \"simplify\", \"make it more creative\"")
                    .font(.system(size: 12))
                    .foregroundStyle(.white.opacity(0.5))
            }
            .padding(12)
            .background(
                backgroundGradient.opacity(0.2)
                    .glassEffect(.regular.interactive(), in: .rect(cornerRadius: 16))
            )
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
        
    }
}

#Preview {
    CustomPromptView(text: .constant("")) {
        print("Submit action")
    }
    .padding()
}
