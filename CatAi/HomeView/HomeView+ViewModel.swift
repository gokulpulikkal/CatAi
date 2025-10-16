//
//  HomeView+ViewModel.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/7/25.
//

import Foundation
import Observation
import Combine

extension HomeView {

    @MainActor
    @Observable
    class HomeViewModel {
        let statusManager = StatusItemManager()
        var pastedText: String = ""

        private var cancellable: AnyCancellable?

        init() {
            subscribeToClipboard()
        }

        private func subscribeToClipboard() {
            cancellable = PasteboardStore.shared.pastedTextPublisher.sink { [weak self] newText in
                self?.pastedText = newText
                self?.statusManager.triggerExcitement(duration: 5)
            }
        }

        func setupStatusItem() {
            statusManager.createStatusItem()
        }
    }
}
