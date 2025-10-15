//
//  PasteboardStore.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/8/25.
//

import Combine
import Foundation

final class PasteboardStore {
    static let shared = PasteboardStore()

    let pastedTextPublisher = PassthroughSubject<String, Never>()
    private(set) var currentPastedText: String = ""

    private init() {}

    func updatePastedText(_ text: String) {
        currentPastedText = text
        pastedTextPublisher.send(text)
    }
}
