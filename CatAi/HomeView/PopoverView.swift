//
//  PopoverView.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/8/25.
//

import SwiftUI

struct PopoverView: View {
    var body: some View {
        VStack(spacing: 16) {
            TextField("Enter text...", text: .constant(""))
                .textFieldStyle(.roundedBorder)
                .frame(width: 200)

            Button("Submit") {
                print("Button tapped")
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
