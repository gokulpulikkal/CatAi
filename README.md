# CatAi

A macOS menu bar application that provides intelligent text processing capabilities using Apple Intelligence.

![macOS](https://img.shields.io/badge/macOS-26.0+-blue)
![Swift](https://img.shields.io/badge/Swift-6.0-orange)
![License](https://img.shields.io/badge/license-MIT-green)

## Overview

CatAi is a lightweight menu bar application that monitors your clipboard and allows you to transform text using on-device AI. With an intuitive interface and Apple Intelligence integration, you can proofread, rewrite, or apply custom AI transformations to your text with a single click.

## Features

- **Clipboard Monitoring** - Automatically detects when text is copied
- **AI Text Transformations**
  - **Proofread**: Fix grammar, spelling, and punctuation
  - **Rewrite**: Improve clarity and tone
  - **Custom**: Apply user-defined AI prompts
- **Menu Bar Integration** - Runs as a native macOS menu bar extra
- **Animated Icon** - Visual feedback when content is detected
- **Listening Indicator** - Shows when the app is actively monitoring
- **Glass Morphism UI** - Modern, elegant interface design
- **On-Device Processing** - All AI operations run locally using Apple Intelligence

## Requirements

### System Requirements
- macOS 26.0 (Sequoia) or later
- Apple Silicon Mac (or compatible Intel Mac)
- Apple Intelligence enabled in System Settings
- Xcode 16+ (for development)

### Framework Dependencies
- SwiftUI
- AppKit
- Combine
- FoundationModels (Apple Intelligence)

## Installation

### For Users

1. Download the latest release from the [Releases](https://github.com/gokulpulikkal/CatAi/releases) page
2. Drag CatAi.app to your Applications folder
3. Launch CatAi
4. Look for the cat icon in your menu bar

### For Developers

1. Clone the repository:
```bash
git clone https://github.com/gokulpulikkal/CatAi.git
cd CatAi
```

2. Open the project in Xcode:
```bash
open CatAi.xcodeproj
```

3. Select your development team in:
   - Project Settings → Signing & Capabilities

4. Build and run:
   - Press `Cmd+R` or click the Run button

## Usage

1. **Launch the app** - CatAi will appear in your menu bar
2. **Copy text** - Copy any text to your clipboard
3. **Click the menu bar icon** - The app will show your clipboard content
4. **Choose a transformation**:
   - Click **Proofread** to fix errors
   - Click **Rewrite** to improve the text
   - Click **Custom** to enter your own AI prompt
5. **Get results** - The transformed text is automatically copied to your clipboard
6. **Paste anywhere** - Use `Cmd+V` to paste the improved text

## Architecture

### Project Structure

```
CatAi/
├── CatAiApp.swift                    # Main app entry point
├── PasteboardStore.swift             # Clipboard monitoring & management
├── Models/
│   └── TransformedText.swift         # AI response model
├── Components/
│   ├── CatAIContentView/            # Main content display
│   ├── ModelAvailabilityViews/      # Apple Intelligence checks
│   ├── ModificationNavBars/         # Action buttons & prompts
│   └── Views/                       # Reusable UI components
└── Assets.xcassets/                 # Icons and animations
```

### Key Components

- **PasteboardStore**: Monitors system clipboard with 1-second polling interval
- **CatAIContentView**: Main UI for displaying and transforming text
- **TransformedText**: Generable model for AI-powered text transformations
- **ModelAvailabilityView**: Checks and displays Apple Intelligence status
- **ActionButton**: Reusable button component with glassmorphic design

### Technologies

- **Swift 6.0** - Primary language with strict concurrency
- **SwiftUI** - Declarative UI framework
- **Combine** - Reactive programming for clipboard monitoring
- **FoundationModels** - Apple Intelligence integration
- **MainActor** - Thread-safe UI updates

## Development

### Build Configuration

```bash
# Build the project
xcodebuild -scheme CatAi build

# Run tests
xcodebuild -scheme CatAi test

# Create archive
xcodebuild -scheme CatAi archive
```

### Key Build Settings
- Swift Version: 6.0
- Deployment Target: macOS 26.0
- Strict Concurrency Checking: Enabled
- MainActor Isolation: Enabled

### Testing

Run unit tests:
```bash
# Using Xcode
Cmd+U

# Using command line
xcodebuild -scheme CatAi -testPlan CatAiTests test
```

## Troubleshooting

### Common Issues

**"Device Not Compatible"**
- Your Mac doesn't support Apple Intelligence
- Requires Apple Silicon or compatible hardware

**"Enable Apple Intelligence"**
- Go to System Settings → Apple Intelligence & Siri
- Enable Apple Intelligence

**"Preparing AI Model"**
- First-time setup, wait for the model to download
- Requires internet connection

**"Model Unavailable"**
- Restart the application
- Check for macOS system updates
- Ensure Apple Intelligence is fully set up

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## Roadmap

- [ ] Support for multiple languages
- [ ] Custom transformation presets
- [ ] Keyboard shortcuts
- [ ] History of transformations
- [ ] Export/import custom prompts

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Built with Apple Intelligence and FoundationModels
- Inspired by the need for quick, on-device AI text processing
- Icons and animations designed for macOS menu bar integration

## Contact

Gokul Das - [@gokulpulikkal](https://github.com/gokulpulikkal)

Project Link: [https://github.com/gokulpulikkal/CatAi](https://github.com/gokulpulikkal/CatAi)

---

Made with ❤️ for macOS
