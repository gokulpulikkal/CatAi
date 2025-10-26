//
//  EnhancedPopoverView.swift
//  CatAi
//
//  Created on 10/16/25.
//

import Combine
import FoundationModels
import SwiftUI

struct PopoverView: View {
    @State private var pastedText: String = PasteboardStore.shared.currentPastedText
    @State private var cancellable: AnyCancellable?

    var body: some View {
        VStack(spacing: 16) {
            // Model is available, show normal content
            PastedContentView(pastedText: $pastedText)
                .frame(minWidth: 300)
        }
        .padding()
        .onAppear {
            pastedText = PasteboardStore.shared.currentPastedText
            cancellable = PasteboardStore.shared.pastedTextPublisher.sink { newText in
                pastedText = newText
            }
        }
        .onDisappear {
            cancellable?.cancel()
        }
    }
}

#Preview {
    PopoverView()
        .frame(width: 400, height: 500)
}
