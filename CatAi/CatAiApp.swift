//
//  CatAiApp.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/2/25.
//

import SwiftUI
import Combine
import FoundationModels

@main
struct CatAiApp: App {
    @State private var isExcited = false
    @State private var cancellable: AnyCancellable?

    var body: some Scene {
//        WindowGroup {
//            HomeView()
//        }

        MenuBarExtra {
            ModelAvailabilityView()
        } label: {
            Image(systemName: isExcited ? "cat.fill" : "cat")
                .onAppear {
                    subscribeToClipboard()
                }
        }
        .menuBarExtraStyle(.window)
    }

    private func subscribeToClipboard() {
        cancellable = PasteboardStore.shared.pastedTextPublisher.sink { _ in
            isExcited = true

            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                isExcited = false
            }
        }
    }
}
