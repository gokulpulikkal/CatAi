//
//  PasteboardStore.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/8/25.
//

import Combine
import AppKit

final class PasteboardStore {
    static let shared = PasteboardStore()

    let pastedTextPublisher = PassthroughSubject<String, Never>()
    private(set) var currentPastedText: String = ""

    private var pasteboardChangeCount: Int
    private var timer: Timer?
    private var isInternalCopy = false

    private init() {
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
        currentPastedText = text
        pastedTextPublisher.send(text)
    }

    func copyToClipboard(_ text: String) {
        isInternalCopy = true
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
    }
}
