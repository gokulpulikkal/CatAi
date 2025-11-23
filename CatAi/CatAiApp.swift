//
//  CatAiApp.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/2/25.
//

@unsafe @preconcurrency import Combine
import FoundationModels
import SwiftUI

@main
struct CatAiApp: App {
    private var pasteboardStore = PasteboardStore.shared
    @State private var isExcited = false
    @State private var cancellable: AnyCancellable?

    var body: some Scene {
        MenuBarExtra {
            ModelAvailabilityView()
                .overlay(alignment: .topTrailing) {
                    Button(
                        "Quit",
                        systemImage: "xmark.circle.fill"
                    ) {
                        NSApp.terminate(nil)
                    }
                    .labelStyle(.iconOnly)
                    .buttonStyle(.glass)
                    .padding(6)
                }
        } label: {
            Image(isExcited ? "ExcitedIcon_1_32x32" :"waitingIcon")
                .task {
                    await subscribeToClipboard()
                }
        }
        .menuBarExtraStyle(.window)
    }

    private func subscribeToClipboard() async {
        cancellable = pasteboardStore.pastedTextPublisher.sink { text in
            guard !text.isEmpty else { return }
            isExcited = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                isExcited = false
            }
        }
    }
}
