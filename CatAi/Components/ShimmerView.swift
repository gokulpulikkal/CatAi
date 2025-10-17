//
//  ShimmerView.swift
//  CatAi
//
//  Created on 10/17/25.
//

import SwiftUI

struct ShimmerView: View {
    @State private var animationOffset: CGFloat = -1.0

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Base overlay with slight opacity
                Rectangle()
                    .fill(Color.gray)

                // Animated shimmer bars
                VStack(spacing: 8) {
                    ForEach(0..<4, id: \.self) { index in
                        HStack(spacing: 8) {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            Color.secondary.opacity(0.3),
                                            Color.secondary.opacity(0.6),
                                            Color.secondary.opacity(0.3)
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .frame(height: 12)
                                .frame(width: index == 3 ? geometry.size.width * 0.4 : geometry.size.width * 0.8)
                                .offset(x: animationOffset * geometry.size.width)
                                .animation(
                                    Animation.easeInOut(duration: 1.2)
                                        .repeatForever(autoreverses: true)
                                        .delay(Double(index) * 0.1),
                                    value: animationOffset
                                )

                            if index == 3 {
                                Spacer()
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    Spacer()
                }
                .padding()
            }
        }
        .onAppear {
            animationOffset = 1.0
        }
        .onDisappear {
            animationOffset = -1.0
        }
    }
}
