//
//  HomeView.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/7/25.
//

import SwiftUI

struct HomeView: View {
    @State private var manager = StatusItemManager()
    @State private var viewModel: HomeViewModel = .init()

    var body: some View {
        Button("Look at the menu ⬆️") {
            manager.triggerExcitement()
        }
        .fixedSize()
        .padding()
        .onAppear {
            manager.createStatusItem()
        }
    }
}
