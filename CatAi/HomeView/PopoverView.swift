//
//  PopoverView.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/8/25.
//

import Combine
import SwiftUI

struct PopoverView: View {
    @State private var pastedText: String = PasteboardStore.shared.currentPastedText
    @State private var cancellable: AnyCancellable?
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(spacing: 16) {
            PastedContentView(pastedText: pastedText)
                .frame(minWidth: 300)
        }
        .padding()
        .focusable()
        .focusEffectDisabled()
        .focused($isFocused)
        .onAppear {
            pastedText = PasteboardStore.shared.currentPastedText
            cancellable = PasteboardStore.shared.pastedTextPublisher.sink { newText in
                pastedText = newText
            }
            isFocused = true
        }
        .onDisappear {
            cancellable?.cancel()
        }
    }
}
