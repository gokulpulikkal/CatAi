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
        CatAIContentView(pastedText: $pastedText)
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
}
