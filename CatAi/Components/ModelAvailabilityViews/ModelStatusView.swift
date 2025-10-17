//
//  ModelStatusView.swift
//  CatAi
//
//  Created on 10/16/25.
//

import SwiftUI
import FoundationModels

/// A utility view that can show the current SystemLanguageModel status for debugging
struct ModelStatusView: View {
    private let model = SystemLanguageModel.default
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Foundation Models Status")
                .font(.headline)
                .fontWeight(.semibold)
            
            HStack {
                Circle()
                    .fill(statusColor)
                    .frame(width: 8, height: 8)
                Text(statusText)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Text(statusDescription)
                .font(.caption2)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.leading)
        }
        .padding()
        .background(Color.gray.opacity(0.05))
        .cornerRadius(8)
    }
    
    private var statusColor: Color {
        switch model.availability {
        case .available:
            return .green
        case .unavailable(.deviceNotEligible):
            return .red
        case .unavailable(.appleIntelligenceNotEnabled):
            return .orange
        case .unavailable(.modelNotReady):
            return .yellow
        case .unavailable:
            return .red
        }
    }
    
    private var statusText: String {
        switch model.availability {
        case .available:
            return "Available"
        case .unavailable(.deviceNotEligible):
            return "Device Not Eligible"
        case .unavailable(.appleIntelligenceNotEnabled):
            return "Apple Intelligence Disabled"
        case .unavailable(.modelNotReady):
            return "Model Not Ready"
        case .unavailable:
            return "Unavailable"
        }
    }
    
    private var statusDescription: String {
        switch model.availability {
        case .available:
            return "Foundation Models is ready to use"
        case .unavailable(.deviceNotEligible):
            return "This device doesn't support Apple Intelligence"
        case .unavailable(.appleIntelligenceNotEnabled):
            return "Enable Apple Intelligence in System Settings"
        case .unavailable(.modelNotReady):
            return "Model is downloading or preparing"
        case .unavailable(let reason):
            return "Unavailable: \(reason)"
        }
    }
}

#Preview {
    ModelStatusView()
        .frame(width: 300)
}