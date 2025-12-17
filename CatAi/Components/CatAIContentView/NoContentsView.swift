//
//  NoContentsView.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 11/16/25.
//

import SwiftUI

struct NoContentsView: View {
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Image(systemName: "cat")
                Text("CatAi")
            }
            .font(.system(size: 15))
            .foregroundStyle(.primary)
            VStack(spacing: 10) {
                Image(systemName: "clipboard")
                    .font(.system(size: 20))
                    .overlay {
                        Text("x")
                            .font(.system(size: 17))
                    }
                Text("No content pasted yet")
                    .font(.system(size: 15))
            }
            .foregroundStyle(.secondary)
            .padding()
            .frame(width: 300)
            .background(background)
        }
        .frame(width: 400, height: 150)
    }

    private var background: some View {
        let rectangle = RoundedRectangle(cornerRadius: 16)

        return rectangle
            .stroke(style: StrokeStyle(lineWidth: 2, dash: [5]))
            .foregroundStyle(.quaternary)
            .glassEffect(in: rectangle)
    }
}

#Preview {
    NoContentsView()
}
