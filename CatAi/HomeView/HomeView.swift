//
//  HomeView.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/7/25.
//

import SwiftUI
import Combine

struct HomeView: View {
    @State private var viewModel: HomeViewModel = .init()
    @State private var pastedText: String = ""
    @State private var cancellable: AnyCancellable?

    var body: some View {
        VStack(spacing: 20) {
            Button("Look at the menu ⬆️") {
                viewModel.statusManager.triggerExcitement()
            }
            .fixedSize()

            PastedContentView(pastedText: pastedText)
                .frame(width: 400)
        }
        .padding()
        .onAppear {
            viewModel.statusManager.createStatusItem()
            cancellable = PasteboardStore.shared.pastedTextPublisher.sink { newText in
                pastedText = newText
            }
        }
    }
}
