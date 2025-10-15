//
//  PopoverView.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/8/25.
//

import SwiftUI
import Combine

struct PopoverView: View {
    @State private var pastedText: String = PasteboardStore.shared.currentPastedText
    @State private var cancellable: AnyCancellable?

    var body: some View {
        VStack(spacing: 16) {
            TextField("Enter text...", text: .constant(""))
                .textFieldStyle(.roundedBorder)
                .frame(width: 200)

            Button("Submit") {
                print("Button tapped")
            }
            .buttonStyle(.borderedProminent)

            PastedContentView(pastedText: pastedText)
                .frame(width: 300)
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
