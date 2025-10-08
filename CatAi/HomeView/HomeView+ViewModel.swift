//
//  HomeView+ViewModel.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/7/25.
//

import AppKit
import Foundation
import Observation

extension HomeView {

    @Observable
    class HomeViewModel {
        let statusManager = StatusItemManager()

        private var pasteboardChangeCount: Int
        private var timer: Timer?

        init() {
            self.pasteboardChangeCount = NSPasteboard.general.changeCount
            startListening()
        }

        deinit {
            stopListening()
        }

        private func startListening() {
            timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
                self?.checkPasteboard()
            }
        }

        private func stopListening() {
            timer?.invalidate()
            timer = nil
        }

        private func checkPasteboard() {
            let currentChangeCount = NSPasteboard.general.changeCount

            if currentChangeCount != pasteboardChangeCount {
                pasteboardChangeCount = currentChangeCount

                if let pastedText = NSPasteboard.general.string(forType: .string) {
                    print("Pasted text: \(pastedText)")
                    statusManager.triggerExcitement(duration: 5)
                }
            }
        }
    }
}
