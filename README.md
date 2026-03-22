<div align="center">

<img src="icon_1024.png" width="128" alt="MinDaha app icon">

# MinDaha

**A lightweight macOS menu bar app that keeps your Mac awake.**

[![macOS 13+](https://img.shields.io/badge/macOS-13.0%2B-000000?logo=apple&logoColor=white)](https://www.apple.com/macos/)
[![Swift 5.9](https://img.shields.io/badge/Swift-5.9-F05138?logo=swift&logoColor=white)](https://swift.org)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

[English](README.md) | [日本語](README_ja.md)

</div>

---

## What is MinDaha?

MinDaha lives in your menu bar and prevents your Mac from sleeping -- no Dock icon, no window clutter. Just click the menu bar icon, pick a duration, and your Mac stays awake.

The name "MinDaha" comes from the Arabic word meaning "he spread/extended it," reflecting how the app extends your Mac's awake time.

## Features

- **Menu bar only** -- runs quietly without a Dock icon or window
- **Flexible timers** -- 15 min, 30 min, 1 hour, 2 hours, 4 hours, or indefinite
- **Display sleep control** -- choose between keeping the display on or just preventing system sleep
- **Launch at Login** -- start automatically when you log in
- **Time remaining** -- see how much time is left at a glance

## How It Works

MinDaha uses Apple's [`IOPMAssertionCreateWithName`](https://developer.apple.com/documentation/iokit/1557134-iopmassertioncreatewithname) API to create power management assertions -- the same mechanism behind macOS's built-in `caffeinate` command.

| Mode | Assertion | Behavior |
|------|-----------|----------|
| Prevent Display Sleep | `PreventUserIdleDisplaySleep` | Display and system stay awake |
| System Sleep Only | `PreventUserIdleSystemSleep` | Display may turn off, system stays awake |

## Installation

### Build from source

```bash
# Clone the repo
git clone https://github.com/your-username/MinDaha.git
cd MinDaha

# Build and create .app bundle
bash scripts/bundle.sh

# Install to /Applications
cp -r .build/release/MinDaha.app /Applications/
```

### Using Xcode

```bash
# Generate Xcode project (requires xcodegen)
xcodegen generate
open MinDaha.xcodeproj
```

Then build and run from Xcode (`Cmd + R`).

## Requirements

| Requirement | Version |
|-------------|---------|
| macOS | 13.0 (Ventura) or later |
| Swift | 5.9+ |
| Xcode | 15.0+ *(optional, for Xcode workflow)* |

## License

[MIT](LICENSE) -- free to use, modify, and distribute.
