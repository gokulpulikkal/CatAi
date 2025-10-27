//
//  PasteboardStore.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/8/25.
//

import Combine
import AppKit

@MainActor
final class PasteboardStore {
    static let shared = PasteboardStore()

    let pastedTextPublisher = CurrentValueSubject<String, Never>("")

    private var pasteboardChangeCount: Int
    private var timer: Timer?
    private var isInternalCopy = false

    private init() {
        self.pasteboardChangeCount = NSPasteboard.general.changeCount
        startListening()
    }

    private func startListening() {
        Task {
            repeat {
                self.checkPasteboard()
                try? await Task.sleep(for: .seconds(1))
            } while true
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

            // Skip if this was an internal copy from the app
            if isInternalCopy {
                isInternalCopy = false
                return
            }

            if let newPastedText = NSPasteboard.general.string(forType: .string) {
                updatePastedText(newPastedText)
            }
        }
    }

    func updatePastedText(_ text: String) {
        pastedTextPublisher.send(text)
    }
    
    func clearStore() {
        pastedTextPublisher.send("")
    }

    func copyToClipboard(_ text: String) {
        isInternalCopy = true
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
    }
}
