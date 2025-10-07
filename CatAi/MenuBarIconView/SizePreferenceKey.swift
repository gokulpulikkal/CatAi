//
//  SizePreferenceKey.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/3/25.
//

import Foundation
import SwiftUI

struct SizePreferenceKey: PreferenceKey {
    static var defaultValue: CGSize = .zero
    static func reduce(value: inout CGSize, nextValue: () -> CGSize) { value = nextValue() }
}
