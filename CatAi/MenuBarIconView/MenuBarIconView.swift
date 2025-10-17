//
//  MenuBarIconView.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/3/25.
//

import Foundation
import SwiftUI
import Combine

struct MenuBarIconView: View {
    var sizePassthrough: PassthroughSubject<CGSize, Never>
    @Binding var animationState: CatAnimationState
    @State private var currentFrame = 0
    @State private var menuShown = false

    let fps = 3.0

    @ViewBuilder
    var mainContent: some View {
        TimelineView(.animation(minimumInterval: 1.0 / fps)) { timeline in
            if let image = loadFrame(currentFrame % animationState.frameCount) {
                Image(nsImage: image)
                    .resizable()
                    .frame(width: 30, height: 30)
                    .onChange(of: timeline.date) { _, _ in
                        currentFrame = (currentFrame + 1) % animationState.frameCount
                    }
                    .onChange(of: animationState) { _, _ in
                        currentFrame = 0
                    }
            } else {
                Image(systemName: "zzz")
                    .resizable()
                    .frame(width: 18, height: 18)
            }
        }
        .fixedSize()
        .onTapGesture {
            menuShown.toggle()
        }
        .popover(isPresented: $menuShown) {
//            PopoverView()
        }
    }

    private func loadFrame(_ frame: Int) -> NSImage? {
        let name = animationState == .sleeping ? "frame_\(frame)_sleep" : "F\(frame)"
        return NSImage(named: name)
    }
    
    var body: some View {
        mainContent
            .overlay(
                GeometryReader { geometryProxy in
                    Color.clear
                        .preference(key: SizePreferenceKey.self, value: geometryProxy.size)
                }
            )
            .onPreferenceChange(SizePreferenceKey.self, perform: { size in
                sizePassthrough.send(size)
            })
    }
}
