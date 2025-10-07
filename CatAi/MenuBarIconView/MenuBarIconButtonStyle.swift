//
//  MenuBarIconButtonStyle.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/3/25.
//

import Foundation
import SwiftUI

struct StatusItemButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(2)
            .frame(maxHeight: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.white.opacity(configuration.isPressed ? 0.3 : 0))
            )
    }
}
