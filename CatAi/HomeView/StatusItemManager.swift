//
//  StatusItemManager.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/2/25.
//

import Combine
import Observation
import SwiftUI

@Observable
final class StatusItemManager {
    private var hostingView: NSHostingView<MenuBarIconView>?
    private var statusItem: NSStatusItem?

    private var sizePassthrough = PassthroughSubject<CGSize, Never>()
    private var sizeCancellable: AnyCancellable?
    private var excitementTimer: Timer?

    var animationState: CatAnimationState = .sleeping

    func createStatusItem() {
        let statusItem: NSStatusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        let hostingView = NSHostingView(rootView:
            MenuBarIconView(
                sizePassthrough: sizePassthrough,
                animationState:
                Binding(
                    get: { self.animationState },
                    set: { self.animationState = $0 }
                )
            )
        )
        hostingView.frame = NSRect(x: 0, y: 0, width: 80, height: 24)
        statusItem.button?.frame = hostingView.frame
        statusItem.button?.addSubview(hostingView)

        self.statusItem = statusItem
        self.hostingView = hostingView

        sizeCancellable = sizePassthrough.sink { [weak self] size in
            let frame = NSRect(origin: .zero, size: .init(width: size.width, height: 24))
            self?.hostingView?.frame = frame
            self?.statusItem?.button?.frame = frame
        }
    }

    func triggerExcitement(duration: TimeInterval = 60) {
        excitementTimer?.invalidate()
        animationState = .excited

        excitementTimer = Timer.scheduledTimer(withTimeInterval: duration, repeats: false) { [weak self] _ in
            self?.animationState = .sleeping
        }
    }
}
