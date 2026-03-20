# MinDaha

A lightweight macOS menu bar app that keeps your Mac awake.

## Features

- **Menu bar only** — no Dock icon, lives quietly in the menu bar
- **Timer options** — 15 min / 30 min / 1 hour / 2 hours / 4 hours / indefinite
- **Display sleep control** — choose between preventing display sleep or system sleep only
- **Launch at Login** — start automatically when you log in
- **Remaining time display** — see how much time is left at a glance

## Requirements

- macOS 13.0 (Ventura) or later
- Swift 5.9+

## Build

```bash
# Build and create .app bundle
bash scripts/bundle.sh

# Run
open .build/release/MinDaha.app

# Install to /Applications
cp -r .build/release/MinDaha.app /Applications/
```

If you have Xcode installed, you can also generate an Xcode project:

```bash
xcodegen generate
open MinDaha.xcodeproj
```

## How It Works

MinDaha uses Apple's [`IOPMAssertionCreateWithName`](https://developer.apple.com/documentation/iokit/1557134-iopmassertioncreatewithname) API to create power management assertions that prevent sleep. This is the same mechanism used by macOS's built-in `caffeinate` command.

- **Prevent Display Sleep** — creates a `PreventUserIdleDisplaySleep` assertion (keeps both display and system awake)
- **System Sleep only** — creates a `PreventUserIdleSystemSleep` assertion (display may turn off, but system stays awake)

## License

MIT
