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
        Button("Look at the menu ⬆️") {
            viewModel.statusManager.triggerExcitement()
        }
        .fixedSize()
        .padding()
        .onAppear {
            viewModel.statusManager.createStatusItem()
        }
    }
}
