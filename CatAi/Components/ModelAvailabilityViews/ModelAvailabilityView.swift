//
//  ModelAvailabilityView.swift
//  CatAi
//
//  Created on 10/16/25.
//

import SwiftUI
import FoundationModels
import AppKit

@Observable
@MainActor
class ModelAvailabilityChecker {
    var availability: SystemLanguageModel.Availability
    
    init() {
        self.availability = SystemLanguageModel.default.availability
    }
    
    func refresh() {
        self.availability = SystemLanguageModel.default.availability
    }
}

struct ModelAvailabilityView: View {
    @State private var checker = ModelAvailabilityChecker()
    
    var body: some View {
        Group {
            switch checker.availability {
            case .available:
                CatAIContentViewContainer()
                
            case .unavailable(.deviceNotEligible):
                DeviceNotEligibleView()
                
            case .unavailable(.appleIntelligenceNotEnabled):
                AppleIntelligenceDisabledView(checker: checker)
                
            case .unavailable(.modelNotReady):
                ModelNotReadyView(checker: checker)
                
            case .unavailable(let other):
                UnknownUnavailableView(reason: other, checker: checker)
            }
        }
    }
}

// MARK: - Device Not Eligible View
struct DeviceNotEligibleView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundColor(.orange)
                .font(.system(size: 32))
            
            Text("Device Not Compatible")
                .font(.headline)
                .fontWeight(.semibold)
            
            Text("Apple Intelligence requires a compatible device. Your current device doesn't support on-device language models.")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            
            Text("This app will work with basic features, but AI-powered functionality is not available.")
                .font(.caption)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.top, 4)
        }
        .padding()
        .frame(minWidth: 300)
    }
}

// MARK: - Apple Intelligence Disabled View
struct AppleIntelligenceDisabledView: View {
    let checker: ModelAvailabilityChecker
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "brain.filled.head.profile")
                .foregroundColor(.blue)
                .font(.system(size: 32))
            
            Text("Enable Apple Intelligence")
                .font(.headline)
                .fontWeight(.semibold)
            
            Text("Apple Intelligence is available on your device but needs to be enabled in Settings.")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            
            VStack(alignment: .leading, spacing: 8) {
                Text("To enable Apple Intelligence:")
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("1. Open System Settings")
                    Text("2. Go to Apple Intelligence & Siri")
                    Text("3. Turn on Apple Intelligence")
                }
                .font(.caption)
                .foregroundColor(.secondary)
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(8)
            
            HStack(spacing: 12) {
                Button(action: {
                    // Open System Preferences/Settings on macOS
                    NSWorkspace.shared.open(URL(string: "x-apple.systempreferences:com.apple.preference.General")!)
                }) {
                    HStack {
                        Image(systemName: "gear")
                        Text("Open System Settings")
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                }
                .buttonStyle(PlainButtonStyle())
                
                Button(action: {
                    checker.refresh()
                }) {
                    HStack {
                        Image(systemName: "arrow.clockwise")
                        Text("Check Again")
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.blue.opacity(0.1))
                    .foregroundColor(.blue)
                    .cornerRadius(8)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding()
        .frame(minWidth: 320)
    }
}

// MARK: - Model Not Ready View
struct ModelNotReadyView: View {
    let checker: ModelAvailabilityChecker
    @State private var isAnimating = false
    
    var body: some View {
        VStack(spacing: 16) {
            // Animated loading indicator
            Image(systemName: "brain.filled.head.profile")
                .foregroundColor(.blue)
                .font(.system(size: 32))
            
            Text("Enable Apple Intelligence")
                .font(.headline)
                .fontWeight(.semibold)
            
            Text("Apple Intelligence is available on your device but needs to be enabled in Settings.")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            
            // Download progress information
            VStack(spacing: 8) {
                Text("To Enable or check download size or progress:")
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("1. Open System Settings")
                    Text("2. Go to Apple Intelligence & Siri")
                    Text("3. View download progress and storage details")
                }
                .font(.caption)
                .foregroundColor(.secondary)
            }
            .padding()
            .background(Color.blue.opacity(0.1))
            .cornerRadius(8)
            
            Text("Please try again in a few moments.")
                .font(.subheadline)
                .foregroundColor(.blue)
                .padding(.top, 4)
            
            HStack(spacing: 12) {
                Button(action: {
                    // Open System Preferences/Settings on macOS
                    NSWorkspace.shared.open(URL(string: "x-apple.systempreferences:com.apple.preference.General")!)
                }) {
                    HStack {
                        Image(systemName: "gear")
                        Text("Open Settings")
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                }
                .buttonStyle(PlainButtonStyle())
                
                Button(action: {
                    checker.refresh()
                }) {
                    HStack {
                        Image(systemName: "arrow.clockwise")
                        Text("Check Again")
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.blue.opacity(0.1))
                    .foregroundColor(.blue)
                    .cornerRadius(8)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding()
        .frame(minWidth: 320)
        .onAppear {
            isAnimating = true
        }
    }
}

// MARK: - Unknown Unavailable View
struct UnknownUnavailableView: View {
    let reason: SystemLanguageModel.Availability.UnavailableReason
    let checker: ModelAvailabilityChecker
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "questionmark.circle.fill")
                .foregroundColor(.red)
                .font(.system(size: 32))
            
            Text("Model Unavailable")
                .font(.headline)
                .fontWeight(.semibold)
            
            Text("The language model is unavailable for an unknown reason.")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            
            Text("Error: \(String(describing: reason))")
                .font(.caption)
                .multilineTextAlignment(.center)
                .foregroundColor(.red)
                .padding()
                .background(Color.red.opacity(0.1))
                .cornerRadius(8)
            
            Text("Please try restarting the app or check for system updates.")
                .font(.caption)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.top, 4)
            
            Button(action: {
                checker.refresh()
            }) {
                HStack {
                    Image(systemName: "arrow.clockwise")
                    Text("Try Again")
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Color.red.opacity(0.1))
                .foregroundColor(.red)
                .cornerRadius(8)
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding()
        .frame(minWidth: 300)
    }
}

// MARK: - Preview
#Preview("Model Availability Check") {
    ModelAvailabilityView()
}

#Preview("Device Not Eligible") {
    DeviceNotEligibleView()
}

#Preview("Apple Intelligence Disabled") {
    AppleIntelligenceDisabledView(checker: ModelAvailabilityChecker())
}

#Preview("Model Not Ready") {
    ModelNotReadyView(checker: ModelAvailabilityChecker())
}
