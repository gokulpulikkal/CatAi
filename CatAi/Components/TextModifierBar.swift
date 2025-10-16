//
//  TextModifierBar.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/16/25.
//

import SwiftUI

struct TextModifierBar: View {
    let onProofread: () -> Void
    let onRewrite: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Button(action: onProofread) {
                VStack(spacing: 4) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 16))
                    Text("Proofread")
                        .font(.caption2)
                }
                .frame(width: 70)
            }
            .buttonStyle(.automatic)

            Button(action: onRewrite) {
                VStack(spacing: 4) {
                    Image(systemName: "arrow.clockwise")
                        .font(.system(size: 16))
                    Text("Rewrite")
                        .font(.caption2)
                }
                .frame(width: 70)
            }
            .buttonStyle(.automatic)
        }
        .padding(12)
        .cornerRadius(12)
    }
}
