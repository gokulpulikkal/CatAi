//
//  HomeView.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/7/25.
//

import SwiftUI

struct HomeView: View {
    @State private var viewModel: HomeViewModel = .init()

    var body: some View {
        VStack(spacing: 20) {
            Button("Look at the menu ⬆️") {
                viewModel.statusManager.triggerExcitement()
            }
            .fixedSize()

            PastedContentView(pastedText: viewModel.pastedText)
                .frame(width: 400)
        }
        .padding()
        .onAppear {
            viewModel.setupStatusItem()
        }
    }
}
