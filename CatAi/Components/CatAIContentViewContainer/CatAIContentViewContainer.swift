//
//  CatAIContentViewContainer.swift
//  CatAi
//
//  Created on 10/16/25.
//

import Combine
import FoundationModels
import SwiftUI

struct CatAIContentViewContainer: View {
    @State private var pastedText: String = ""
    @State private var cancellable: AnyCancellable?

    var body: some View {
        VStack(spacing: 16) {
            // Model is available, show normal content
            CatAIContentView(pastedText: $pastedText)
                .frame(minWidth: 300)
        }
        .padding()
        .task {
            cancellable = PasteboardStore.shared.pastedTextPublisher.sink { newText in
                guard !newText.isEmpty else { return }
                pastedText = newText
            }
        }
        .onChange(of: pastedText) {
            if pastedText.isEmpty {
                PasteboardStore.shared.clearStore()
            }
        }
    }
}

#Preview {
    CatAIContentViewContainer()
        .frame(width: 400, height: 500)
}
