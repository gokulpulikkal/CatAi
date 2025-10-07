//
//  CatAnimationState.swift
//  CatAi
//
//  Created by Gokul Pulikkal on 10/7/25.
//

enum CatAnimationState {
    case sleeping
    case excited

    var frameCount: Int {
        switch self {
        case .sleeping: return 4
        case .excited: return 8
        }
    }

    var framePrefix: String {
        switch self {
        case .sleeping: return "frame_\(frame)_sleep"
        case .excited: return "F\(frame)"
        }
    }

    private var frame: String { "" }
}
